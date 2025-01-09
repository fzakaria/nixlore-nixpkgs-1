From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.scipy: 1.14.1 -> 1.15.1
Date: Thu, 09 Jan 2025 11:32:25 +0000
Message-ID: <370923.rc1908618101@nixpkgs.nixlore.dev>
In-Reply-To: <370923.patch.595caa6fdac4@nixpkgs.nixlore.dev>
References: <370923@nixpkgs.nixlore.dev> <370923.patch.595caa6fdac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370923#discussion_r1908618101
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -130,7 +125,7 @@ buildPythonPackage {
>    nativeCheckInputs = [
>      hypothesis
>      # Failed: DID NOT WARN. No warnings of type (<class 'DeprecationWarning'>, <class 'PendingDeprecationWarning'>, <class 'FutureWarning'>) were emitted.

```suggestion
```
