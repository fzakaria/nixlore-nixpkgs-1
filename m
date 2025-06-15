From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Sun, 15 Jun 2025 12:34:34 +0000
Message-ID: <415364.rc2147811714@nixpkgs.nixlore.dev>
In-Reply-To: <415364.patch.9a6664318337@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.patch.9a6664318337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2147811714
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autoray/default.nix b/pkgs/development/python-modules/autoray/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  disabled = pythonOlder "3.9";
> +
> +  # Use fetchPypi to avoid the updater script to migrate it to `reactivex` which
> +  # is being developed in the same repository
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "autoray";
> +    sha256 = "sha256-5a9sYrp8O+ijayqxnjRMcV80eNOaDkd1Wq02VXK8kPg=";

```suggestion
    hash = "sha256-5a9sYrp8O+ijayqxnjRMcV80eNOaDkd1Wq02VXK8kPg=";
```

Same for others.
