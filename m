From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: remove dependencies on build time only dependencies
Date: Mon, 07 Jul 2025 22:03:59 +0000
Message-ID: <423266.rc2191076170@nixpkgs.nixlore.dev>
In-Reply-To: <423266@nixpkgs.nixlore.dev>
References: <423266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423266#discussion_r2191076170
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/copy-libtool-files-from-packages.diff b/pkgs/development/interpreters/php/copy-libtool-files-from-packages.diff
> @@ -0,0 +1,45 @@
> [...]
> +@@ -5,6 +5,10 @@ dnl comments starting with # and empty newlines from the included files.
> + m4_include([build/ax_check_compile_flag.m4])
> + m4_include([build/ax_gcc_func_attribute.m4])
> + m4_include([build/libtool.m4])
> ++m4_include([build/ltoptions.m4])
> ++m4_include([build/ltsugar.m4])
> ++m4_include([build/ltversion.m4])
> ++m4_include([build/lt~obsolete.m4])

How will these work if you remove them?
