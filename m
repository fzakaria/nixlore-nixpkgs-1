From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textcompare: init at 0.1.2
Date: Sun, 06 Apr 2025 04:53:02 +0000
Message-ID: <396190.rc2030037339@nixpkgs.nixlore.dev>
In-Reply-To: <396190.rc2030032955@nixpkgs.nixlore.dev>
References: <396190@nixpkgs.nixlore.dev> <396190.rc2030032955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396190#discussion_r2030037339
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textcompare/package.nix b/pkgs/by-name/te/textcompare/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Simple desktop app to compare old and new text";
> +    homepage = "https://github.com/josephmawa/TextCompare";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ iamanaws ];
> +    mainProgram = "io.github.josephmawa.TextCompare";

Yeah, I don't like it either. But that's just the way it is—it's a consistent naming convention across those packages. Most users will never see the binary name because they use the desktop entries, and if there are any issues, the documentation/resources will point to that name. So for now, let's stick with it.
