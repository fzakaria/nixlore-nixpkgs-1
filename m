From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.tsplib95: init at 0.7.1
Date: Fri, 11 Jul 2025 07:27:25 +0000
Message-ID: <424236.rc2199897006@nixpkgs.nixlore.dev>
In-Reply-To: <424236.patch.97b958dc9ba9@nixpkgs.nixlore.dev>
References: <424236@nixpkgs.nixlore.dev> <424236.patch.97b958dc9ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424236#discussion_r2199897006
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsplib95/default.nix b/pkgs/development/python-modules/tsplib95/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A library for working with TSPLIB 95 files.";
> +    homepage = "https://github.com/rhgrant10/tsplib95";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ thattemperature ];
> +  };

```suggestion
  meta = {
    description = "A library for working with TSPLIB 95 files.";
    homepage = "https://github.com/rhgrant10/tsplib95";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ thattemperature ];
  };
```
