From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit*: update qiskit and remove deprecated packages
Date: Tue, 16 Sep 2025 15:30:21 +0000
Message-ID: <357208.rc2352893959@nixpkgs.nixlore.dev>
In-Reply-To: <357208.patch.2aaa09c7f095@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev> <357208.patch.2aaa09c7f095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208#discussion_r2352893959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -1,77 +1,109 @@
> [...]
> +  disabled = pythonOlder "3.9";
>  
>    src = fetchFromGitHub {
>      owner = "Qiskit";
>      repo = "qiskit";
> -    tag = version;
> -    hash = "sha256-WHfsl/T4lmnvkGY7gF5PStilGq3G66TZG9oB1tKwuOQ=";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
tag is doing that already
