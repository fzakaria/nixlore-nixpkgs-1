From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 16:09:55 +0000
Message-ID: <397658.rc2073743290@nixpkgs.nixlore.dev>
In-Reply-To: <397658.rc2073536351@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.rc2073536351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073743290
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,213 @@
> [...]
> +      ${fmpy}/bin/fmpy simulate $fmu \
> +        --fmi-logging \
> +        --output-file $out/$name.csv \
> +        | tee $out/$name.out
> +    done
> +  '';
> +
> +  passthru = {

Good catch!
