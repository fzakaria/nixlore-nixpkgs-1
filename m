From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sun, 06 Oct 2024 00:32:38 +0000
Message-ID: <339874.c2395240334@nixpkgs.nixlore.dev>
In-Reply-To: <339874@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#issuecomment-2395240334
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the packages use the [unstable updater](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/unstable-updater.nix)? I believe @dec05eba wants users to use the latest commit to master.

These days gpu screen recorder has proper versions and I now also created a tag for the latest release and will continue doing so for new releases. The tag is now visible here: https://git.dec05eba.com/gpu-screen-recorder/ (version 4.1.11). I recommend using the latest release instead of master now. There is also a changelog for versions available here: https://git.dec05eba.com/gpu-screen-recorder-gtk/tree/com.dec05eba.gpu_screen_recorder.appdata.xml#n82
