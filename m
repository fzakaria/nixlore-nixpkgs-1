From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: partially revert #181674
Date: Mon, 23 Oct 2023 20:44:55 +0000
Message-ID: <262135.c1775991362@nixpkgs.nixlore.dev>
In-Reply-To: <262135@nixpkgs.nixlore.dev>
References: <262135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262135#issuecomment-1775991362
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this isn't even a bug and they've just changed the behaviour as intended, who knows. 
Fedora and Arch should be affected by this too, as they have same rules, so will see.
Ubuntu and Pop!_OS on the other hand shouldn't as they have have [different rules](https://github.com/pop-os/nvidia-graphics-drivers/blob/master/debian/71-nvidia.rules) with [custom C program that creates devices](https://github.com/pop-os/nvidia-graphics-drivers/blob/master/debian/device-create/ub-device-create.c).
