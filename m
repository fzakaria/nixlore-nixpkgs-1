From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgda: fix mysql
Date: Tue, 21 Jan 2025 01:02:08 +0000
Message-ID: <375044.rc1922945205@nixpkgs.nixlore.dev>
In-Reply-To: <375044.patch.3d7ef2f051da@nixpkgs.nixlore.dev>
References: <375044@nixpkgs.nixlore.dev> <375044.patch.3d7ef2f051da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375044#discussion_r1922945205
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgda/0001-gcc14-fix.patch b/pkgs/development/libraries/libgda/0001-gcc14-fix.patch
> @@ -0,0 +1,37 @@
> +From d9cc38bf8ea3b4ba194c44fb9aa35bd022acdf4a Mon Sep 17 00:00:00 2001
> +From: wxt <3264117476@qq.com>
> +Date: Sun, 19 Jan 2025 21:28:52 +0800
> +Subject: [PATCH] gcc14 fix
> +

Fedora also fixes ldap but it does not look like we use that: https://src.fedoraproject.org/rpms/libgda5/blob/rawhide/f/libgda5-configure-c99.patch
