From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 31 Mar 2024 16:19:13 +0000
Message-ID: <294641.c2028812673@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2028812673
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well the issue isnt nvidia specific as far as I can tell, but rather something to do with permissions. I dont think it can see my GPU at all, nvenc or not. I mentioned in the reply earlier today that I tried with and without `CAP_SYS_ADMIN` and that does not help however If I would have to guess the issue might stem from this running as a user unit.

So it works for me with `vaapi` and AMD + Wayland (or Xorg) on unstable -- but more, asking did you try without the module (so just like you would normally run it, without this PR) as your user (so not root) but with `CAP_SYS_ADMIN`? Trying to see if it's something wrong with the PR, or if just running it without `systemd` as your user with `CAP_SYS_ADMIN` behaves the same way.
