From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ada-url: init at 2.7.7
Date: Wed, 27 Mar 2024 06:00:36 +0000
Message-ID: <297294.rc1540517743@nixpkgs.nixlore.dev>
In-Reply-To: <297294.patch.9e0fe5df005b@nixpkgs.nixlore.dev>
References: <297294@nixpkgs.nixlore.dev> <297294.patch.9e0fe5df005b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297294#discussion_r1540517743
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada-url/package.nix b/pkgs/by-name/ad/ada-url/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  buildInputs = [ cxxopts ];
> +  meta = with lib; {
> +    homepage = "https://www.ada-url.com/";
> +    description = "WHATWG-compliant and fast URL parser written in modern C++";
> +    license = licenses.asl20;
> +    # maintainers = with maintainers; [ genevieve-me ];
> +  };

Please include `platforms`
```suggestion
    platforms = [ "x86_64-linux" ];
  };
```
