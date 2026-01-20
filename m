From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 1.0.7 -> 1.3.0, gcc15: backport aarch64 ICE on vreg split
Date: Tue, 20 Jan 2026 14:53:02 +0000
Message-ID: <320616.rc2708702247@nixpkgs.nixlore.dev>
In-Reply-To: <320616.patch.7e3600b5fa82@nixpkgs.nixlore.dev>
References: <320616@nixpkgs.nixlore.dev> <320616.patch.7e3600b5fa82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320616#discussion_r2708702247
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/15/aarch64-sve-rtx.patch b/pkgs/development/compilers/gcc/patches/15/aarch64-sve-rtx.patch
> @@ -0,0 +1,87 @@
> +Without the change `linhwy-1.3.0` ICEs when built for aarc64-linux as:

```suggestion
Without the change `libhwy-1.3.0` ICEs when built for aarch64-linux as:
```
