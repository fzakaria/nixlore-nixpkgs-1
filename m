From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] axmldec: init at 1.2.0
Date: Mon, 30 Oct 2023 23:58:00 +0000
Message-ID: <263474.rc1376914117@nixpkgs.nixlore.dev>
In-Reply-To: <263474.patch.e3453eac4aa9@nixpkgs.nixlore.dev>
References: <263474@nixpkgs.nixlore.dev> <263474.patch.e3453eac4aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263474#discussion_r1376914117
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/axmldec/package.nix b/pkgs/by-name/ax/axmldec/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      This tool accepts either a binary or a text XML file and prints the
> +      decoded XML to the standard output or a file. It also allows you to
> +      extract the decoded AndroidManifest.xml directly from an APK file.
> +    '';
> +    homepage = "https://github.com/ytsutano/axmldec";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ franciscod ];
> +    platforms = platforms.unix ++ platforms.windows;

```suggestion
    description = "Stand-alone binary AndroidManifest.xml decoder";
    longDescription = ''
      This tool accepts either a binary or a text XML file and prints the
      decoded XML to the standard output or a file. It also allows you to
      extract the decoded AndroidManifest.xml directly from an APK file.
    '';
    homepage = "https://github.com/ytsutano/axmldec";
    license = licenses.isc;
    mainProgram = "axmldec";
    maintainers = with maintainers; [ franciscod ];
    platforms = platforms.unix ++ platforms.windows;
```
