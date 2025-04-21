From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher-unwrapped: backport Qt 6.9 fix for darwin
Date: Mon, 21 Apr 2025 12:16:43 +0000
Message-ID: <400306.c2818299973@nixpkgs.nixlore.dev>
In-Reply-To: <400306@nixpkgs.nixlore.dev>
References: <400306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400306#issuecomment-2818299973
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> --------- Report for 'aarch64-darwin' ---------
> 2 packages failed to build:
> prismlauncher prismlauncher-unwrapped
> ```
> 
> ```
> FAIL!  : ResourceFolderModelTest::test_removeResource() 'expire_timer.isActive()' returned FALSE. (Timer has expired. The update never finished.)
>    Loc: [/tmp/nix-build-prismlauncher-unwrapped-9.4.drv-0/source/tests/ResourceFolderModel_test.cpp(171)]
> ```

Seems like something timed out. My aarch64-darwin builder seems to build this successfully
