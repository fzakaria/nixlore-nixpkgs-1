From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weaver: init at 0.9.2
Date: Tue, 10 Sep 2024 13:49:26 +0000
Message-ID: <340922.rc1752018738@nixpkgs.nixlore.dev>
In-Reply-To: <340922.patch.e3f5b04c90a3@nixpkgs.nixlore.dev>
References: <340922@nixpkgs.nixlore.dev> <340922.patch.e3f5b04c90a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340922#discussion_r1752018738
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weaver/package.nix b/pkgs/by-name/we/weaver/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "OpenTelemetry tool for dealing with semantic conventions and application telemetry schemas";
> +    homepage = "https://github.com/open-telemetry/weaver";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ aaronjheng ];
> +    mainProgram = "weaver";

```suggestion
  meta = {
    description = "OpenTelemetry tool for dealing with semantic conventions and application telemetry schemas";
    homepage = "https://github.com/open-telemetry/weaver";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ aaronjheng ];
    mainProgram = "weaver";
```
