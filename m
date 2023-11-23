From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alp: init at 1.1.17
Date: Thu, 23 Nov 2023 14:02:17 +0000
Message-ID: <268588.rc1403429130@nixpkgs.nixlore.dev>
In-Reply-To: <268588.patch.2b87cdd1179e@nixpkgs.nixlore.dev>
References: <268588@nixpkgs.nixlore.dev> <268588.patch.2b87cdd1179e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268588#discussion_r1403429130
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alp/package.nix b/pkgs/by-name/al/alp/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      cat $out | grep '${version}'
> +      '';
> +  };
> +  meta = with lib; {
> +    description = "alp - android-linux-pam";
> +    homepage = "https://github.com/gernotfeichter/alp";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ gernotfeichter ];

```suggestion
    license = licenses.gpl2Only;
    mainProgram = "alp";
    maintainers = with maintainers; [ gernotfeichter ];
```
