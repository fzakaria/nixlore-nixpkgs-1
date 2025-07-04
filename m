From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cloud ddns package
Date: Fri, 04 Jul 2025 05:25:16 +0000
Message-ID: <422214.rc2184446957@nixpkgs.nixlore.dev>
In-Reply-To: <422214.patch.e6b97449daa8@nixpkgs.nixlore.dev>
References: <422214@nixpkgs.nixlore.dev> <422214.patch.e6b97449daa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422214#discussion_r2184446957
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-ddns/package.nix b/pkgs/by-name/cl/cloud-ddns/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    '';
> +    homepage = "https://github.com/jason-m/cloud-ddns";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ jason-m ];
> +    platforms = platforms.unix;
> +    mainProgram = "cloud-ddns";
> +  };
> +}

```suggestion
})
```
