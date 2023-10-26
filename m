From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] axmldec: init at 1.2.0
Date: Thu, 26 Oct 2023 11:14:08 +0000
Message-ID: <263474.rc1372990382@nixpkgs.nixlore.dev>
In-Reply-To: <263474.rc1372489211@nixpkgs.nixlore.dev>
References: <263474@nixpkgs.nixlore.dev> <263474.rc1372489211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263474#discussion_r1372990382
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/axmldec/package.nix b/pkgs/by-name/ax/axmldec/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    mainProgram = "axmldec";
> +    description = "Stand-alone binary AndroidManifest.xml decoder";
> +    longDescription = ''
> +      This tool accepts either a binary or a text XML file and prints the
> +      decoded XML to the standard output or a file. It also allows you to
> +      extract the decoded AndroidManifest.xml directly from an APK file.

@h7x4 this markup is not meant to be employed on meta.description, but on Markdown text files.

Indeed, nothing similar to it appears on Nix files, except in `#` comments.

`rg -n --column -i --heading --no-config -e \`\\\{.\*\\\}`
