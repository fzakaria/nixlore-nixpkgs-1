From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutosvg: init at 0.0.7
Date: Wed, 04 Jun 2025 16:19:03 +0000
Message-ID: <410666.rc2126987657@nixpkgs.nixlore.dev>
In-Reply-To: <410666.rc2126341638@nixpkgs.nixlore.dev>
References: <410666@nixpkgs.nixlore.dev> <410666.rc2126341638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410666#discussion_r2126987657
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  patches = [
> +    # https://github.com/sammycage/plutosvg/pull/29
> +    ./0001-Emit-correct-pkg-config-file-if-paths-are-absolute.patch

I have also noticed this issue, it is already fixed upstream with https://github.com/sammycage/plutosvg/pull/31. I was planning to add it as a patch with the PR updating pcsx2 but I can create a separate PR earlier if you need it.
