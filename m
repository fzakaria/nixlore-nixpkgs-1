From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-cloud-iam: 2.18.3 -> 2.19.0
Date: Fri, 30 May 2025 18:55:15 +0000
Message-ID: <409586.rc2116470446@nixpkgs.nixlore.dev>
In-Reply-To: <409586.patch.5b53db3dba24@nixpkgs.nixlore.dev>
References: <409586@nixpkgs.nixlore.dev> <409586.patch.5b53db3dba24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409586#discussion_r2116470446
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-iam/default.nix b/pkgs/development/python-modules/google-cloud-iam/default.nix
> @@ -11,23 +12,23 @@
> [...]
> -    pname = "google_cloud_iam";
> -    inherit version;
> -    hash = "sha256-JlStzDhOHRigXFxO5V+MWxZcsjt0ECzNS8JV1ITFCnk=";
> +  src = fetchFromGitHub {
> +    owner = "googleapis";
> +    repo = "google-cloud-python";
> +    tag = "google-cloud-iam-v${version}";
> +    sha256 = "sha256-E1LISOLQcXqUMTTPLR+lwkR6gF1fuGGB44j38cIK/Z4=";

```suggestion
    hash = "sha256-E1LISOLQcXqUMTTPLR+lwkR6gF1fuGGB44j38cIK/Z4=";
```
