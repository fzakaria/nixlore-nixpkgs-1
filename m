From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] concord: init at 2.2.1
Date: Tue, 25 Jun 2024 01:33:42 +0000
Message-ID: <321523.rc1651850354@nixpkgs.nixlore.dev>
In-Reply-To: <321523.rc1650247370@nixpkgs.nixlore.dev>
References: <321523@nixpkgs.nixlore.dev> <321523.rc1650247370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321523#discussion_r1651850354
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord/package.nix b/pkgs/by-name/co/concord/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Cogmasters";
> +    repo = "concord";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-8k/W6007U1/s3vx03i1929a5RKZtpW/jOr4JDwmzwp8=";
> +  };
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}"];

I know it was super nitty but a lot of people have been working hard to reformat all of nixpkgs with the new official formatter. There might come a time in the future where a formatting check is added and the PR won't merge unless it passes. So it's good to get in the habit of making sure you run the official formatter on your nix files. :)

Thanks for making the changes and the PR. Looks great!
