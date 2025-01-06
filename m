From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add an extraPackages option
Date: Mon, 06 Jan 2025 07:45:11 +0000
Message-ID: <371084.c2572486257@nixpkgs.nixlore.dev>
In-Reply-To: <371084@nixpkgs.nixlore.dev>
References: <371084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371084#issuecomment-2572486257
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We do add everything from environment.systemPackages here already.

Right, but that seems to be a very non-NixOS-y way of doing things. I don't want to have `ffmpeg` installed on my system ( definitely not by default when installing nextcloud) and yet it would be quite useful to have `ffmpeg` in nextcloud's `PATH`.

As for backwards-compatibility, maybe we can warn about for a release or two and then actually switch to `extraPackages`.
