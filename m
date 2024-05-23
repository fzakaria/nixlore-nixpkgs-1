From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Thu, 23 May 2024 11:57:37 +0000
Message-ID: <269042.rc1611566948@nixpkgs.nixlore.dev>
In-Reply-To: <269042@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#discussion_r1611566948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesonlsp/patches/disable-tests-that-require-network-access.patch b/pkgs/by-name/me/mesonlsp/patches/disable-tests-that-require-network-access.patch
> @@ -0,0 +1,75 @@
> [...]
> +--- a/tests/integration/meson.build
> ++++ b/tests/integration/meson.build
> +@@ -47,7 +47,7 @@ wrap_files = files(
> +     'wrap-test/vorbis.wrap',
> + )
> +
> +-test('wrap-test', wrap_tester, args: [wrap_files], timeout: 200000)
> ++# test('wrap-test', wrap_tester, args: [wrap_files], timeout: 200000)

```suggestion
```
