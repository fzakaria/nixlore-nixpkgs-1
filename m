From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 19:18:05 +0000
Message-ID: <367695.c2695325369@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2695325369
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a go at rebuilding, but hipblastlt-gfx1030 failed to build again...  thought the patch would exclude hipblastlt from building if it wasn't a gfx9* or gfx11* card?  Maybe I missed something though.

Error message is same as before: ` ... theMasterLibrary = list(masterLibraries.values())[0] ... `

Full build log attached
[zscjilhdczvvpa323bs8fh3n5h1dnsc9-hipblaslt-gfx1030-6.3.3.drv.nix-log.txt](https://github.com/user-attachments/files/19059024/zscjilhdczvvpa323bs8fh3n5h1dnsc9-hipblaslt-gfx1030-6.3.3.drv.nix-log.txt)

Built from commit 497bf52674e2587cee0b8b2b22a8706f53a2b038 (HEAD -> rocm-update, origin/rocm-update)
