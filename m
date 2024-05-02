From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumafly: init at 3.2.0.0
Date: Thu, 02 May 2024 13:12:38 +0000
Message-ID: <306907.rc1587614110@nixpkgs.nixlore.dev>
In-Reply-To: <306907.patch.bf22d293fad5@nixpkgs.nixlore.dev>
References: <306907@nixpkgs.nixlore.dev> <306907.patch.bf22d293fad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306907#discussion_r1587614110
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    exec = "Lumafly";
> +    icon = "lumafly";
> +    comment = meta.description;
> +    type = "Application";
> +    categories = [ "Game" ];
> +  })];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

https://github.com/NixOS/nixpkgs/issues/208242
