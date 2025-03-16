From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/userborn: starts to late for systemd-oomd
Date: Sun, 16 Mar 2025 18:31:12 +0000
Message-ID: <383179.c2727582246@nixpkgs.nixlore.dev>
In-Reply-To: <383179@nixpkgs.nixlore.dev>
References: <383179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383179#issuecomment-2727582246
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is really the case, this is an upstream systemd bug and should be reported there. We alias Userborn to `systemd-sysusers.service` so all the ordering works as designed by systemd.

systemd-sysusers also doesn't run in the initrd.
