From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Thu, 20 Feb 2025 17:50:59 +0000
Message-ID: <383191.rc1964089086@nixpkgs.nixlore.dev>
In-Reply-To: <383191.rc1964075982@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev> <383191.rc1964075982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#discussion_r1964089086
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    repo = "whisperX";
> +    tag = "v${version}";
> +    hash = "sha256-Wb9jKTs0rTdgjvcnKl1P8Uh6b5jzlkKgQBcJYA+7+W4=";
> +  };
> +
> +  nativeBuildInputs = lib.optionals cudaSupport ( with cudaPackages; [
> +
> +  ]);

Sorry, these were WIP commits, I didnt mean to push this.
