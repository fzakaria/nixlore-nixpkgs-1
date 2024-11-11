From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Mon, 11 Nov 2024 10:57:44 +0000
Message-ID: <353386.rc1836490344@nixpkgs.nixlore.dev>
In-Reply-To: <353386.patch.9305c76f0611@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.patch.9305c76f0611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1836490344
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "textual_autocomplete";
> +  version = "3.0.0a12";
> +  pyproject = true;
> +
> +  # Alpha versions of this packages are only available on Pypi for some reason
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-HSyeTSTH9XWryMYSy2q//0cG9qqrm5OVBrldroRUkwk=";

```suggestion
    hash = "sha256-HSyeTSTH9XWryMYSy2q//0cG9qqrm5OVBrldroRUkwk=";
```
