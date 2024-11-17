From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pyautocorpus: init at 0.1.12
Date: Sun, 17 Nov 2024 22:02:52 +0000
Message-ID: <273104.rc1845663763@nixpkgs.nixlore.dev>
In-Reply-To: <273104.patch.c77512a11b08@nixpkgs.nixlore.dev>
References: <273104@nixpkgs.nixlore.dev> <273104.patch.c77512a11b08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273104#discussion_r1845663763
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautocorpus/default.nix b/pkgs/development/python-modules/pyautocorpus/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [
> +    pcre
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/seanmacavaney/pyautocorpus";
> +    license = licenses.mit;
> +    description = "A python interface to the AutoCorpus library";

```suggestion
    description = "Python interface to the AutoCorpus library";
```
