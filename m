From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sat, 05 Oct 2024 22:13:46 +0000
Message-ID: <339874.c2395211612@nixpkgs.nixlore.dev>
In-Reply-To: <339874@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#issuecomment-2395211612
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the packages use the [unstable updater](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/unstable-updater.nix)? I believe @dec05eba wants users to use the latest commit to master.
