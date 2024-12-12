From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.splunk-sdk: init at 2.1.0
Date: Thu, 12 Dec 2024 06:18:49 +0000
Message-ID: <364328.rc1881450126@nixpkgs.nixlore.dev>
In-Reply-To: <364328.patch.ad253f9d6731@nixpkgs.nixlore.dev>
References: <364328@nixpkgs.nixlore.dev> <364328.patch.ad253f9d6731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364328#discussion_r1881450126
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/splunk-sdk/default.nix b/pkgs/development/python-modules/splunk-sdk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "splunklib" ];
> +
> +  meta = {
> +    description = "The Splunk Enterprise Software Development Kit (SDK) for Python";
> +    homepage = "https://github.com/splunk/splunk-sdk-python";

```suggestion
    homepage = "https://github.com/splunk/splunk-sdk-python";
    changelog = "https://github.com/splunk/splunk-sdk-python/releases/tag/${version}";
```
