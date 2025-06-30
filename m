From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Mon, 30 Jun 2025 09:47:21 +0000
Message-ID: <421200.rc2174673144@nixpkgs.nixlore.dev>
In-Reply-To: <421200.r2970597594@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.r2970597594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2174673144
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/jib-cli/default.nix b/pkgs/build-support/jib-cli/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with lib; {
> +    description = "Container image builder for Java using Jib CLI";
> +    homepage = "https://github.com/GoogleContainerTools/jib";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];
> +    platforms = platforms.linux;
> +  };
> +}

```suggestion
})
```
