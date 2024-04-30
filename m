From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Tue, 30 Apr 2024 20:43:32 +0000
Message-ID: <307683.rc1585503833@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1585503833
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = with lib; {
> +    description = "A Validated Lighting Simulation Tool";
> +    homepage = "https://github.com/LBNL-ETA/Radiance";
> +    license = licenses.radiance;
> +    maintainers = with maintainers; [ robwalt ];
> +    mainProgram = "rad";
> +  };
> +}

Close the parenthesis opened above before `finalAttrs`
```suggestion
})
```
