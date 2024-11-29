From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] philipstv: init at 2.1.1
Date: Fri, 29 Nov 2024 09:29:31 +0000
Message-ID: <359886.rc1863222518@nixpkgs.nixlore.dev>
In-Reply-To: <359886.patch.93dcf8df4c2c@nixpkgs.nixlore.dev>
References: <359886@nixpkgs.nixlore.dev> <359886.patch.93dcf8df4c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359886#discussion_r1863222518
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/philipstv/default.nix b/pkgs/development/python-modules/philipstv/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    requests-mock
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
