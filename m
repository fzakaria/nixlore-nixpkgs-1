From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfga: init at 1.5.3
Date: Fri, 10 May 2024 09:05:30 +0000
Message-ID: <310534.rc1596494215@nixpkgs.nixlore.dev>
In-Reply-To: <310534.rc1596490456@nixpkgs.nixlore.dev>
References: <310534@nixpkgs.nixlore.dev> <310534.rc1596490456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310534#discussion_r1596494215
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    $out/bin/openfga completion fish > $completions_dir/openfga.fish
> +    installShellCompletion $completions_dir/*
> +  '';
> +
> +  meta = {
> +    description = "A high performance and flexible authorization/permission engine built for developers and inspired by Google Zanzibar";
> +    homepage = "https://openfga.dev/";
> +    mainProgram = "openfga";

:+1:  Done
