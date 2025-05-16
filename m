From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 16 May 2025 18:24:06 +0000
Message-ID: <406725.rc2093504684@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2093238279@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2093238279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2093504684
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +              })
> +            ]
> +          );
> +      });
> +    })
> +  ];
> +in
> +buildGoModule rec {

I was able to shrink it down to one `let .. in` without `rec`. lmk if that works!
