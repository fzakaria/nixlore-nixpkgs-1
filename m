From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: unstable-2023-11-18 -> unstable-2024-05-21
Date: Tue, 28 May 2024 14:46:33 +0000
Message-ID: <315118.c2135419190@nixpkgs.nixlore.dev>
In-Reply-To: <315118@nixpkgs.nixlore.dev>
References: <315118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315118#issuecomment-2135419190
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>if cap_sys_admin+ep capability is added for gsr-kms-server then a popup asking for recording wont show up everytime you try to record on amd/intel or on wayland, which is useful for starting replay on system startup and it also makes it less annoying to use. cap_sys_nice+ep capability can also be added on gpu-screen-recorder binary which improves screen recording performance when the game you are recording is drops below the recording video fps target, especially when you record with constant framerate mode.

This'll require a separate module/option and not just editing this package. I do this in my config, which has what it would look like in nixpkgs: https://github.com/keenanweaver/nix-config/blob/main/modules/apps/gpu-screen-recorder/default.nix

(Also, I'm that guy that has been emailing you about the weird replay delays!)
