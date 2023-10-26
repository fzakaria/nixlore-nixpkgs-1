From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] axmldec: init at 1.2.0
Date: Thu, 26 Oct 2023 02:12:10 +0000
Message-ID: <263474.rc1372493946@nixpkgs.nixlore.dev>
In-Reply-To: <263474.rc1372490030@nixpkgs.nixlore.dev>
References: <263474@nixpkgs.nixlore.dev> <263474.rc1372490030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263474#discussion_r1372493946
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/axmldec/package.nix b/pkgs/by-name/ax/axmldec/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +      This tool accepts either a binary or a text XML file and prints the
> +      decoded XML to the standard output or a file. It also allows you to
> +      extract the decoded AndroidManifest.xml directly from an APK file.
> +    '';
> +    homepage = "https://github.com/ytsutano/axmldec";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ franciscod ];
> +    platforms = platforms.unix;

No, not really. But we keep a long list of architectures and try to keep the packages' list of supported ones equal to what upstream specifies. Have a look at https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix if you're interested
