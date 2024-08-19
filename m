From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Mon, 19 Aug 2024 19:16:15 +0000
Message-ID: <334700.rc1722240347@nixpkgs.nixlore.dev>
In-Reply-To: <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev> <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#discussion_r1722240347
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = " Take screnshots of your reMarkable tablet over SSH";
> +    homepage = "https://github.com/cloudsftp/reSnap";
> +    license = with licenses; [mit];
> +    maintainers = with maintainers; [_404wolf];
> +    mainProgram = "reSnap";
> +  };

```suggestion
  meta = {
    description = " Take screnshots of your reMarkable tablet over SSH";
    homepage = "https://github.com/cloudsftp/reSnap";
    license = with lib.licenses; [ mit ];
    maintainers = with lib.maintainers; [ _404wolf ];
    mainProgram = "reSnap";
  };
```
