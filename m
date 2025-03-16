From: "Interpause" <Interpause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker `--gpus all` hangs due to segfault in ibnvidia-container.so while `--device nvidia.com/gpu=all` is fine?
Date: Sun, 16 Mar 2025 08:11:46 +0000
Message-ID: <371527.c2727255305@nixpkgs.nixlore.dev>
In-Reply-To: <371527@nixpkgs.nixlore.dev>
References: <371527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371527#issuecomment-2727255305
X-GitHub-Login: Interpause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had an opportunity to update for the first time in a while. Seems fixed now, not sure since when:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.18, NixOS, 25.05 (Warbler), 25.05beta767267.6607cf789e54`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
