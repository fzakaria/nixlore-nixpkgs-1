From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] energyplus: init at 24.1.0
Date: Mon, 29 Apr 2024 04:21:21 +0000
Message-ID: <306971.rc1582524985@nixpkgs.nixlore.dev>
In-Reply-To: <306971.rc1581850904@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev> <306971.rc1581850904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971#discussion_r1582524985
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/energyplus/package.nix b/pkgs/by-name/en/energyplus/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cp $out/lib/"${pname}-${version}" $out/bin/energyplus
> +  '';
> +
> +  # It might be desirable to do the fixup. According to the error message this would probably involve ${removeReferencesTo}/bin/remove-references-to ?
> +  dontFixup = true;
> +
> +  meta = with lib; {
> +    description = "EnergyPlus™ is a whole building energy simulation program that engineers, architects, and researchers use to model both energy consumption and water use in buildings. ";

Thanks for the review! And sorry for not getting this right earlier 🙈
