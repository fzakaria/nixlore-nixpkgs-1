From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.wolframalpha: init at 5.1.3
Date: Mon, 18 Nov 2024 07:06:44 +0000
Message-ID: <342110.rc1845986879@nixpkgs.nixlore.dev>
In-Reply-To: <342110.patch.bbda2abc320f@nixpkgs.nixlore.dev>
References: <342110@nixpkgs.nixlore.dev> <342110.patch.bbda2abc320f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342110#discussion_r1845986879
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wolframalpha/default.nix b/pkgs/development/python-modules/wolframalpha/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    jaraco-context
> +    more-itertools
> +    xmltodict
> +    httpx
> +    multidict
> +  ];
> +
> +  doCheck = false;

```suggestion
  doCheck = false; # require network access
```
I'm assuming
