From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lipo-go: init at 0.9.3
Date: Sun, 29 Dec 2024 07:12:09 +0000
Message-ID: <368367.rc1899075655@nixpkgs.nixlore.dev>
In-Reply-To: <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
References: <368367@nixpkgs.nixlore.dev> <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368367#discussion_r1899075655
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lipo-go/package.nix b/pkgs/by-name/li/lipo-go/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    version = "${version}/${CI_COMMIT_SHORT_SHA}";
> +  };
> +  meta = {
> +    description = "This lipo is designed to be compatible with macOS lipo, written in golang.";
> +    homepage = "https://github.com/konoui/lipo";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
> +    platforms = go.meta.platforms;

Removed now.
But I want to know why we should remove this line.
