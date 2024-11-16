From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgraph-cli: init a 1.9.0
Date: Sat, 16 Nov 2024 22:00:59 +0000
Message-ID: <314619.rc1845248356@nixpkgs.nixlore.dev>
In-Reply-To: <314619.patch.ae1d8fc4da79@nixpkgs.nixlore.dev>
References: <314619@nixpkgs.nixlore.dev> <314619.patch.ae1d8fc4da79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314619#discussion_r1845248356
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msgraph-cli/package.nix b/pkgs/by-name/ms/msgraph-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  passthru.updateScript = ./update.sh;
> +  meta = with lib; {
> +    mainProgram = "mgc";
> +    description = "Microsoft Graph CLI";
> +    homepage = "https://github.com/microsoftgraph/msgraph-cli";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];
> +    platforms = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" ];

```suggestion
    platforms = [
      "aarch64-darwin"
      "x86_64-darwin"
      "x86_64-linux"
    ];
```
