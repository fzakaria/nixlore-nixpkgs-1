From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: init at 2.1.0
Date: Thu, 04 Apr 2024 01:56:31 +0000
Message-ID: <296350.rc1550763844@nixpkgs.nixlore.dev>
In-Reply-To: <296350.rc1550346304@nixpkgs.nixlore.dev>
References: <296350@nixpkgs.nixlore.dev> <296350.rc1550346304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296350#discussion_r1550763844
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    command = "komac --version";
> +  };
> +
> +  meta = with lib; {
> +    description = "The Community Manifest Creator for WinGet";
> +    homepage = "https://github.com/russellbanks/Komac";
> +    changelog = "https://github.com/russellbanks/Komac/releases/tag/${src.rev}";
> +    license = licenses.gpl3;

I didn't notice gpl3 is deprecated specifier https://github.com/NixOS/nixpkgs/commit/9d5bd8b835ddd62db5857b86fcda5af00c237bfa and komac clarified to allow later versions 🙇‍♂️ 

Updated in https://github.com/NixOS/nixpkgs/pull/296350/commits/aa5635a987033c122ab055f67036d88ea6e759a8

(Should I squash into 1 `komac: init` commit?)
