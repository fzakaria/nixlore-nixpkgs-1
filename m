From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xwayland-satellite broken on master
Date: Thu, 31 Oct 2024 22:41:07 +0000
Message-ID: <352725.c2450972585@nixpkgs.nixlore.dev>
In-Reply-To: <352725@nixpkgs.nixlore.dev>
References: <352725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352725#issuecomment-2450972585
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR updating `xwayland` was backported to `nixos-24.05`, and although that branch has no `xwayland-satellite` to break, my niri flake has a package that works on `nixos-24.05` and when i try to check if the same regression applies there, i see no issue. This suggests the issue may not be caused by an `xwayland` update after all, since the backported PR (https://github.com/NixOS/nixpkgs/pull/352314) does not break an `xwayland-satellite` built against `nixos-24.05`

![image](https://github.com/user-attachments/assets/9f2ff7ab-765c-4882-9525-7b5237f6fa3b)
