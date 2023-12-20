From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add more details on testers.testVersion
Date: Wed, 20 Dec 2023 10:44:29 +0000
Message-ID: <275585.rc1432553353@nixpkgs.nixlore.dev>
In-Reply-To: <275585.patch.b47d073e2d10@nixpkgs.nixlore.dev>
References: <275585@nixpkgs.nixlore.dev> <275585.patch.b47d073e2d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275585#discussion_r1432553353
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -30,38 +30,55 @@ meta.pkgConfigModules = [ "libfoo" ];
> [...]
> -  package = key;
> -  command = "KeY --help";
> -  # Wrong '2.5' version in the code. Drop on next version.
> -  version = "2.5";
> -};
> +:::{.example #ex-testversion-different-commandversion}
> +
> +# Specifying a different command and version

```suggestion
# Check the program version using a specified command and expected output
```
