From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 22:14:57 +0000
Message-ID: <341095.rc1862722988@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.dc38494af007@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.dc38494af007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862722988
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gevent-eventemitter/default.nix b/pkgs/development/python-modules/gevent-eventemitter/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-aW4OsQi3N5yAMdbTd8rxbb2qYMfFJBR4WQFIXvxpiMw=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  dependencies = [ gevent ];
> +  nativeCheckInputs = [
> +    coverage
> +    pytestCheckHook

```suggestion
    pytestCheckHook
    pytest-cov-stub
    coveralls
```
From dev_requirements.txt
