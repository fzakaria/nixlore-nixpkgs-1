From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Mon, 04 Mar 2024 21:30:56 +0000
Message-ID: <293312.rc1511825359@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#discussion_r1511825359
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/update_cores.py b/pkgs/applications/emulators/retroarch/update_cores.py
> @@ -209,7 +208,7 @@ def get_repo_hash_from_core_def(core_def):
>  def main():
>      # If you don't want to update all cores, pass the name of the cores you
>      # want to update on the command line. E.g.:
> -    # $ ./update.py citra snes9x
> +    # $ ./update.py snes9x

The example probably intends to demonstrate that you can pass multiple cores at once, so I think that `citra` should be replaced by something else.
(I vote for Flycast. Reasoning: most emulator developers have... a strong dislike (to say the least) for RetroArch, so let's go for one that officially supports it)
