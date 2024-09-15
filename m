From: "Azelphur" <Azelphur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nvidia-container-toolkit_1.15.0-rc.3_?= =?utf-8?q?=E2=86=92_1.16.1?=
Date: Sun, 15 Sep 2024 07:44:26 +0000
Message-ID: <341911.c2351440532@nixpkgs.nixlore.dev>
In-Reply-To: <341911@nixpkgs.nixlore.dev>
References: <341911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341911#issuecomment-2351440532
X-GitHub-Login: Azelphur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A (hopefully useful) tidbit of information for the packager: The package [pulls from GitLab](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/nv/nvidia-container-toolkit/package.nix#L26), however NVIDIA have moved away from GitLab now. The last available version on GitLab was 1.15.0-rc3. The [GitLab repo](https://gitlab.com/nvidia/container-toolkit/container-toolkit) contains a link to the [new github repo](https://github.com/NVIDIA/nvidia-container-toolkit) that has the newer version available.
