From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockstream-electrs: init at 0.4.1
Date: Tue, 29 Oct 2024 22:22:47 +0000
Message-ID: <299761.rc1821601157@nixpkgs.nixlore.dev>
In-Reply-To: <299761.patch.680d27ad8478@nixpkgs.nixlore.dev>
References: <299761@nixpkgs.nixlore.dev> <299761.patch.680d27ad8478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299761#discussion_r1821601157
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blockstream-electrs/package.nix b/pkgs/by-name/bl/blockstream-electrs/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Blockstream fork of Electrs specialized for high load";
> +    homepage = "https://github.com/Blockstream/electrs";
> +    license = with licenses; [mit];
> +    maintainers = with maintainers; [delta1];
> +    mainProgram = "electrs";
> +  };

```suggestion
  meta = {
    description = "Blockstream fork of Electrs specialized for high load";
    homepage = "https://github.com/Blockstream/electrs";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ delta1 ];
    mainProgram = "electrs";
  };
```
