From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 22:44:03 +0000
Message-ID: <307880.rc1667487664@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667487664
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/0002-Rely-on-libcd_is_blob_a_linker_signature.patch b/pkgs/by-name/cc/cctools/0002-Rely-on-libcd_is_blob_a_linker_signature.patch
> @@ -0,0 +1,47 @@
> [...]
> +index 7c158fa..229e11a 100644
> +--- a/libstuff/code_directory.c
> ++++ b/libstuff/code_directory.c
> +@@ -146,22 +146,6 @@ static const char* format_version_xyz(uint32_t version)
> +  */
> + int codedir_is_linker_signed(const char* data, uint32_t size)
> + {
> +-#if 1

```suggestion
-#if 1
+#if 0
```

can just modify the #if 1 -> #if 0 and then don't need to delete anything.
