From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.whisper: cleanup
Date: Tue, 18 Feb 2025 07:10:28 +0000
Message-ID: <382964.rc1959180531@nixpkgs.nixlore.dev>
In-Reply-To: <382964.rc1958856053@nixpkgs.nixlore.dev>
References: <382964@nixpkgs.nixlore.dev> <382964.rc1958856053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382964#discussion_r1959180531
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
> @@ -23,18 +23,19 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "openai";
>      repo = "whisper";
> -    rev = "517a43ecd132a2089d85f4ebc044728a71d49f6e";
> -    hash = "sha256-RYcQC70E27gtW4gzoPJU132Dm7CnSg8d2/GEfyUyXU4=";
> +    tag = "v${version}";
> +    hash = "sha256-6wfHJM2pg+y1qUfVF1VRG86G3CtQ+UNIwMXR8pPi2k4=";
>    };

Ok, I thought that the tag did not exist when you packaged this version. I'm reverting this then.
