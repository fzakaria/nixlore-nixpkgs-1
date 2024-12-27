From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Fri, 27 Dec 2024 23:31:02 +0000
Message-ID: <368427.rc1898749617@nixpkgs.nixlore.dev>
In-Reply-To: <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1898749617
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  meta = with lib; {
> +    description = "Multi-platform media application that allows you to watch content from multiple platforms in a single application";
> +    longDescription = ''Grayjay is a multi-platform media application that allows you to watch content from multiple platforms in a single application. Using an extendable plugin system developers can make new integrations with additional platforms. Plugins are cross-compatible between Android and Desktop.'';
> +    homepage = "https://grayjay.app/desktop/";
> +    license = {
> +      fullName = "FUTO Source First License 1.1";
> +      url = "https://gitlab.futo.org/videostreaming/Grayjay.Desktop/-/blob/master/LICENSE.md";
> +    };

Should be added to the license list. Also missing `free = false` and `redistributable = true`.

https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix
