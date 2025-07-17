From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Thu, 17 Jul 2025 08:31:16 +0000
Message-ID: <417836.rc2212682013@nixpkgs.nixlore.dev>
In-Reply-To: <417836.patch.f909a4733b40@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev> <417836.patch.f909a4733b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#discussion_r2212682013
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1332,6 +1332,10 @@ Adding `pytest` is not required, since it is included with `pytestCheckHook`.
>  
>  :   To append additional command-line arguments to `pytest`.
>  
> +`dontDisableSourceMoudleTestPaths`

Maybe:

```suggestion
enableSourceMoudleTestPaths
```
