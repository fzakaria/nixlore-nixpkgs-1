From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pr: init at 0.0.2
Date: Thu, 14 Nov 2024 13:27:57 +0000
Message-ID: <330063.rc1842221893@nixpkgs.nixlore.dev>
In-Reply-To: <330063.rc1705233343@nixpkgs.nixlore.dev>
References: <330063@nixpkgs.nixlore.dev> <330063.rc1705233343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330063#discussion_r1842221893
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pr/package.nix b/pkgs/by-name/gi/git-pr/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-7Ka8p5X8nQBXKiT6QsWOWMQJL8rePKrHz/LZU1W+oQ8=";
> +  };
> +
> +  vendorHash = "sha256-tu5C7hz6UTgn/jCCotXzZHlUmGVNERhA7Osxi31Domk=";
> +
> +  postInstall = ''
> +    mv $out/bin/ssh $out/bin/git-pr

Agreed. @Sigmanificient ping
