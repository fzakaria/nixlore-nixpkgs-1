From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support azure_data_explorer component
Date: Wed, 27 Nov 2024 00:46:47 +0000
Message-ID: <359438.rc1859495599@nixpkgs.nixlore.dev>
In-Reply-To: <359438.patch.54f25b85873f@nixpkgs.nixlore.dev>
References: <359438@nixpkgs.nixlore.dev> <359438.patch.54f25b85873f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359438#discussion_r1859495599
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-kusto-data/default.nix b/pkgs/development/python-modules/azure-kusto-data/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pythonImportsCheck = [ "azure.kusto.data" ];
> +
> +  meta = {
> +    changelog = "https://github.com/Azure/azure-kusto-python/releases/tag/v${version}";
> +    description = "Kusto Data Client";
> +    homepage = "https://github.com/Azure/azure-kusto-python";
> +    license = lib.licenses.mit;
> +    maintainer = with lib.maintainers; [ pyrox0 ];

```suggestion
    maintainers = with lib.maintainers; [ pyrox0 ];
```
