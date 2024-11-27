From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support azure_data_explorer component
Date: Wed, 27 Nov 2024 00:46:41 +0000
Message-ID: <359438.rc1859495550@nixpkgs.nixlore.dev>
In-Reply-To: <359438.patch.4cdafcf6917d@nixpkgs.nixlore.dev>
References: <359438@nixpkgs.nixlore.dev> <359438.patch.4cdafcf6917d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359438#discussion_r1859495550
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-kusto-ingest/default.nix b/pkgs/development/python-modules/azure-kusto-ingest/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pythonImportsCheck = [ "azure.kusto.ingest" ];
> +
> +  meta = {
> +    changelog = "https://github.com/Azure/azure-kusto-python/releases/tag/v${version}";
> +    description = "Kusto Ingest Client";
> +    homepage = "https://github.com/Azure/azure-kusto-python";
> +    license = lib.licenses.mit;
> +    maintainer = with lib.maintainers; [ pyrox0 ];

```suggestion
    maintainers = with lib.maintainers; [ pyrox0 ];
```
