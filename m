From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objfw: move passthru test to its own file
Date: Mon, 23 Dec 2024 16:40:30 +0000
Message-ID: <367625.rc1895940423@nixpkgs.nixlore.dev>
In-Reply-To: <367625.patch.e8c67697a225@nixpkgs.nixlore.dev>
References: <367625@nixpkgs.nixlore.dev> <367625.patch.e8c67697a225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367625#discussion_r1895940423
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/test-build-and-run.nix b/pkgs/by-name/ob/objfw/test-build-and-run.nix
> @@ -0,0 +1,40 @@
> +clangStdenv: objfw: writeTextDir:

```suggestion
{
clangStdenv,
objfw,
writeTextDir
}:
```
