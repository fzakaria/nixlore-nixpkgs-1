From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexapdf: init at 1.0.2
Date: Thu, 23 May 2024 08:31:56 +0000
Message-ID: <313917.rc1611248079@nixpkgs.nixlore.dev>
In-Reply-To: <313917.patch.99bc8179e8fe@nixpkgs.nixlore.dev>
References: <313917@nixpkgs.nixlore.dev> <313917.patch.99bc8179e8fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313917#discussion_r1611248079
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexapdf/package.nix b/pkgs/by-name/he/hexapdf/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  passthru.updateScript = bundlerUpdateScript "hexapdf";
> +
> +  meta = with lib; {
> +    description = "Versatile PDF creation and manipulation library";
> +    homepage = "https://hexapdf.gettalong.org/";
> +    changelog = "https://github.com/gettalong/hexapdf/blob/master/CHANGELOG.md";
> +    license = licenses.agpl3Only;

I am uncertain whether this is correct.
It is released under the AGPL license, but with a commercial licence available (see also https://gettalong.at/hexapdf/).
Should we include the commercial option here?

Related links:
- Website about commercial license: https://gettalong.at/hexapdf/
- Custom LICENSE file in source code repository: https://github.com/gettalong/hexapdf/blob/master/LICENSE
- official website: https://hexapdf.gettalong.org/
