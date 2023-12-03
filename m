From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-json: init at unstable-2023-09-21
Date: Sun, 03 Dec 2023 15:45:21 +0000
Message-ID: <268982.rc1413139659@nixpkgs.nixlore.dev>
In-Reply-To: <268982.patch.f03629728793@nixpkgs.nixlore.dev>
References: <268982@nixpkgs.nixlore.dev> <268982.patch.f03629728793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268982#discussion_r1413139659
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-packages/hare-json/default.nix b/pkgs/development/hare-packages/hare-json/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://git.sr.ht/~sircmpwn/hare-json/";
> +    description = "This package provides JSON support for Hare";
> +    license = with licenses; [];

```suggestion
    license = with licenses; [ mpl20 ];
```
