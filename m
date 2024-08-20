From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Tue, 20 Aug 2024 06:09:09 +0000
Message-ID: <335989.rc1722737777@nixpkgs.nixlore.dev>
In-Reply-To: <335989@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#discussion_r1722737777
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oama/default.nix b/pkgs/tools/networking/oama/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    time
> +    twain
> +    unix
> +    utf8-string
> +    warp
> +    yaml
> +  ];
> +

isn't here needed to be:
```Nix
meta = with lib; {
<> 
};
```
?
