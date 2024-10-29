From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-automation: init at 1.0.0
Date: Tue, 29 Oct 2024 15:37:53 +0000
Message-ID: <352108.rc1821082257@nixpkgs.nixlore.dev>
In-Reply-To: <352108.patch.193498f4bacf@nixpkgs.nixlore.dev>
References: <352108@nixpkgs.nixlore.dev> <352108.patch.193498f4bacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352108#discussion_r1821082257
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-automation/default.nix b/pkgs/development/python-modules/azure-mgmt-automation/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # has no tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "azure.mgmt.automation" ];
> +
> +  meta = with lib; {
> +    description = "This is the Microsoft Azure Automation Client Library";
> +    homepage = "https://github.com/Azure/azure-sdk-for-python";

```suggestion
    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/automation/azure-mgmt-automation";
    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-automation_${version}/sdk/automation/azure-mgmt-automation/CHANGELOG.md";
```
