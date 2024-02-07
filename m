From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heynote: init at 1.6.0
Date: Wed, 07 Feb 2024 22:15:19 +0000
Message-ID: <287071.rc1482160953@nixpkgs.nixlore.dev>
In-Reply-To: <287071.patch.7929252ae15f@nixpkgs.nixlore.dev>
References: <287071@nixpkgs.nixlore.dev> <287071.patch.7929252ae15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287071#discussion_r1482160953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heynote/package.nix b/pkgs/by-name/he/heynote/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    homepage = "https://github.com/heyman/heynote";
> +    changelog = "https://github.com/heyman/heynote/releases/tag/v${version}";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ Ligthiago ];
> +    mainProgram = "heynote";
> +  };
> +}

```suggestion
}

```
