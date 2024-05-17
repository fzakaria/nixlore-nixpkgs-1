From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yoink: init at 0.5.0
Date: Fri, 17 May 2024 02:03:24 +0000
Message-ID: <312119.rc1604252082@nixpkgs.nixlore.dev>
In-Reply-To: <312119.patch.3eea303691e0@nixpkgs.nixlore.dev>
References: <312119@nixpkgs.nixlore.dev> <312119.patch.3eea303691e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312119#discussion_r1604252082
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yoink/package.nix b/pkgs/by-name/yo/yoink/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorSha256 = "sha256-cnfh2D/k4JP9BNlI+6FVLBFyk5XMIYG/DotUdAZaY0Q=";
> +  meta = with lib; {
> +    homepage = "https://github.com/MrMarble/yoink";
> +    description = "Automatically download freeleech torrents";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hogcycle ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/MrMarble/yoink";
    description = "Automatically download freeleech torrents";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ hogcycle ];
  };
```
