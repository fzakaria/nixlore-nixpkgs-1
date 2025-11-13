From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Thu, 13 Nov 2025 15:09:37 +0000
Message-ID: <413335.rc2523834295@nixpkgs.nixlore.dev>
In-Reply-To: <413335.patch.ee9e18e982b8@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev> <413335.patch.ee9e18e982b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#discussion_r2523834295
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-agnocomplete/default.nix b/pkgs/development/python-modules/django-agnocomplete/default.nix

According to [the docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes):

> `meta.description` must: [...] Not start with the definite or an indefinite article.

```suggestion
    description = "front-end agnostic toolbox for autocompletion fields";
```
