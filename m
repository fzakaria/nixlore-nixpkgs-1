From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-car: init at 2.16.0
Date: Fri, 08 Aug 2025 19:12:01 +0000
Message-ID: <423507.rc2263815752@nixpkgs.nixlore.dev>
In-Reply-To: <423507.patch.49c595eeac6d@nixpkgs.nixlore.dev>
References: <423507@nixpkgs.nixlore.dev> <423507.patch.49c595eeac6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423507#discussion_r2263815752
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-car/package.nix b/pkgs/by-name/go/go-car/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "A content addressable archive utility";

```suggestion
    description = "Content addressable archive utility";
```
Not start with the definite or an indefinite article.
