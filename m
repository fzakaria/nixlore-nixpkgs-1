From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-alloydb-auth-proxy: init at 1.11.3
Date: Wed, 04 Dec 2024 20:50:32 +0000
Message-ID: <357420.rc1870261938@nixpkgs.nixlore.dev>
In-Reply-To: <357420.patch.93382b5e83e7@nixpkgs.nixlore.dev>
References: <357420@nixpkgs.nixlore.dev> <357420.patch.93382b5e83e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357420#discussion_r1870261938
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix b/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "Utility for connecting securely to your AlloyDB instances";
> +    longDescription = ''
> +      The AlloyDB Auth Proxy is a binary that provides IAM-based authorization and encryption when connecting to an AlloyDB instance.
> +
> +      See the Connecting Overview page for more information on connecting to an AlloyDB instance, or the About the proxy page for details on how the AlloyDB Auth Proxy works.
> +    '';
> +    homepage = "https://github.com/GoogleCloudPlatform/alloydb-auth-proxy";
> +    license = lib.licenses.asl20;

Let's add the changelog entry as well:

```suggestion
    changelog = "https://github.com/GoogleCloudPlatform/alloydb-auth-proxy/releases/tag/v${version}";
    license = lib.licenses.asl20;
```
