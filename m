From: "rksm" <rksm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsure: init at 0.4.0
Date: Thu, 17 Apr 2025 17:38:13 +0000
Message-ID: <399504.rc2049399810@nixpkgs.nixlore.dev>
In-Reply-To: <399504.patch.80ff9ef98cf9@nixpkgs.nixlore.dev>
References: <399504@nixpkgs.nixlore.dev> <399504.patch.80ff9ef98cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399504#discussion_r2049399810
X-GitHub-Login: rksm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "filiph";
> +    repo = "unsure";
> +    rev = "123712482b7053974cbef9ffa7ba46c1cdfb765f";
> +    hash = "sha256-rn10vy6l12ToiqO4vGVT4N7WNlj6PY/r+xVzjmYqILw=";
> +  };
> +
> +  autoPubspecLock = ./pubspec.lock;

Isn't this what [autoPubspecLock does?](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/dart/build-dart-application/default.nix#L64). In any case, I changed it.
