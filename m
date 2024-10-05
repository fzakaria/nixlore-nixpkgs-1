From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: fix libnvrtc patching
Date: Sat, 05 Oct 2024 15:09:48 +0000
Message-ID: <346642.rc1788628189@nixpkgs.nixlore.dev>
In-Reply-To: <346642.patch.53996944a9f2@nixpkgs.nixlore.dev>
References: <346642@nixpkgs.nixlore.dev> <346642.patch.53996944a9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346642#discussion_r1788628189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/fix-dlopen-cuda.patch b/pkgs/development/python-modules/tinygrad/fix-dlopen-cuda.patch
> @@ -3,8 +3,8 @@ index a30c8f53..e2078ff6 100644
>  --- a/tinygrad/runtime/autogen/cuda.py
>  +++ b/tinygrad/runtime/autogen/cuda.py
>  @@ -145,7 +145,19 @@ def char_pointer_cast(string, encoding='utf-8'):
> -

Did you strip the final space here? I think that is important.

You can ignore whitespace removal with git in attributes for patch and diff files.
