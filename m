From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.12.4-alpha
Date: Sun, 03 Nov 2024 19:23:50 +0000
Message-ID: <302886.rc1827049221@nixpkgs.nixlore.dev>
In-Reply-To: <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
References: <302886@nixpkgs.nixlore.dev> <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302886#discussion_r1827049221
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightning-terminal/default.nix b/pkgs/applications/blockchains/lightning-terminal/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "All-in-one Lightning node management tool that includes LND, Loop, Pool, Faraday, and Tapd.";
> +    homepage = "https://github.com/lightninglabs/lightning-terminal";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ HannahMR ];

```suggestion
  meta = {
    description =
      "All-in-one Lightning node management tool that includes LND, Loop, Pool, Faraday, and Tapd";
    homepage = "https://github.com/lightninglabs/lightning-terminal";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ HannahMR ];
```
