From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Fri, 14 Feb 2025 20:39:43 +0000
Message-ID: <361923.c2660222553@nixpkgs.nixlore.dev>
In-Reply-To: <361923@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#issuecomment-2660222553
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are great suggestions and this is my first time packaging a Rust program so I appreciate the feedback. Almost everything I agree with but one thing:

> ```diff
> -    repo = pname;
> -    rev = "v${version}";
> +    repo = "qcp";
> +    tag = "v${version}";
> ```

Did you intend to fully replace the `rev` with `tag`? I hadn't seen that become the norm and figured it'd break the older fetcher calls.
