From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pr: init at 0.0.2
Date: Tue, 06 Aug 2024 09:37:39 +0000
Message-ID: <330063.rc1705233343@nixpkgs.nixlore.dev>
In-Reply-To: <330063.patch.3e3b44bb91c7@nixpkgs.nixlore.dev>
References: <330063@nixpkgs.nixlore.dev> <330063.patch.3e3b44bb91c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330063#discussion_r1705233343
X-GitHub-Login: Aleksanaa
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

Maybe git-ssh is better, as suggested in https://github.com/picosh/git-pr/tree/v0.0.2?tab=readme-ov-file#docker. Also there's a `web` which is the server side. Is that also needed? (The server side also needs some resource files)
