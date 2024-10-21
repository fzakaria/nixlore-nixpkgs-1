From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pymumble: 1.6.1 -> unstable-2024-10-2
Date: Mon, 21 Oct 2024 07:53:19 +0000
Message-ID: <350131.rc1808277012@nixpkgs.nixlore.dev>
In-Reply-To: <350131.patch.b3528b87e1a7@nixpkgs.nixlore.dev>
References: <350131@nixpkgs.nixlore.dev> <350131.patch.b3528b87e1a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350131#discussion_r1808277012
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
> @@ -9,26 +9,20 @@
> [...]
>  
> -  postPatch = ''
> -    # Changes all `library==x.y.z` statements to just `library`
> -    # So that we aren't constrained to a specific version
> -    sed -i 's/\(.*\)==.*/\1/' requirements.txt
> -  '';
> -
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
