From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec2bin: init at 1.51
Date: Mon, 13 Jan 2025 18:26:39 +0000
Message-ID: <370834.rc1913634432@nixpkgs.nixlore.dev>
In-Reply-To: <370834.patch.62bcaff544db@nixpkgs.nixlore.dev>
References: <370834@nixpkgs.nixlore.dev> <370834.patch.62bcaff544db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370834#discussion_r1913634432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srec2bin/package.patch b/pkgs/by-name/sr/srec2bin/package.patch
> @@ -0,0 +1,70 @@
> [...]
> +-LD = $(CC)
> +-
> +-BIN2SREC_EXE = bin2srec$(EXE_SUFFIX)
> +-SREC2BIN_EXE = srec2bin$(EXE_SUFFIX)
> +-BINSPLIT_EXE = binsplit$(EXE_SUFFIX)
> ++BIN2SREC_EXE = bin2srec
> ++SREC2BIN_EXE = srec2bin
> ++BINSPLIT_EXE = binsplit

We can reduce the patch size if we just define EXEC_SUFFIX to empty string
