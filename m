From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termpaint: init at 0.3.0
Date: Mon, 26 Aug 2024 08:54:46 +0000
Message-ID: <335576.rc1730927346@nixpkgs.nixlore.dev>
In-Reply-To: <335576.patch.8e014cc63038@nixpkgs.nixlore.dev>
References: <335576@nixpkgs.nixlore.dev> <335576.patch.8e014cc63038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335576#discussion_r1730927346
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termpaint/package.nix b/pkgs/by-name/te/termpaint/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "-Dttyrescue-path=libexec/"
> +    "-Dttyrescue-install=true"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "low level terminal interface library";

```suggestion
    description = "Low level terminal interface library";
    homepage = "https://github.com/termpaint/termpaint";
```
