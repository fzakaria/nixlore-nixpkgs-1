From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-klock: 0.5.0 -> 0.5.1
Date: Thu, 15 Feb 2024 22:03:52 +0000
Message-ID: <268373.rc1491722517@nixpkgs.nixlore.dev>
In-Reply-To: <268373.patch.3a35d0c2506a@nixpkgs.nixlore.dev>
References: <268373@nixpkgs.nixlore.dev> <268373.patch.3a35d0c2506a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268373#discussion_r1491722517
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-klock/default.nix b/pkgs/applications/networking/cluster/kubectl-klock/default.nix
> @@ -1,17 +1,23 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
>  
>    src = fetchFromGitHub {
>      owner = "applejag";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-fR97rTMFwtqVH9wqKy1+EzKKg753c18v8VDCQ2Y69+s=";
> +    sha256 = "sha256-q7Wq1mTjOB7tT66+LWIwwqltQcQSHD/VHLO7nCTZTQ0=";

```suggestion
    hash = "sha256-q7Wq1mTjOB7tT66+LWIwwqltQcQSHD/VHLO7nCTZTQ0=";
```

for SRI hashes `hash` is preferred
