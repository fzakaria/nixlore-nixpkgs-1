From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: nixos container with private networking no longer start
Date: Thu, 15 Jan 2026 21:29:22 +0000
Message-ID: <389104.c3756958434@nixpkgs.nixlore.dev>
In-Reply-To: <389104@nixpkgs.nixlore.dev>
References: <389104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389104#issuecomment-3756958434
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to https://github.com/fpletz/nixos-nspawn due to increasingly many problems with nixos-containers. It's not quite a dropin replacement, but close enough.

And it just works. It's networkd on both the host and the guest side, without any insane shell scripts whatsoever.
