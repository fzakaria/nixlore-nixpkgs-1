From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Sat, 02 Nov 2024 14:27:35 +0000
Message-ID: <341239.rc1826579117@nixpkgs.nixlore.dev>
In-Reply-To: <341239.patch.f4a439136b44@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.patch.f4a439136b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1826579117
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    '';
> +    homepage = "https://github.com/bluescan/tacent";
> +    changelog = "https://github.com/bluescan/tacent/releases/tag/v${version}";
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ PopeRigby ];
> +    platforms = lib.platforms.linux;
> +  };
> +

```suggestion
```

Spurious newline
