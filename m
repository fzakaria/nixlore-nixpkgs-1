From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: init at 0.5
Date: Mon, 25 Mar 2024 11:23:25 +0000
Message-ID: <298449.rc1537431852@nixpkgs.nixlore.dev>
In-Reply-To: <298449.rc1537429774@nixpkgs.nixlore.dev>
References: <298449@nixpkgs.nixlore.dev> <298449.rc1537429774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298449#discussion_r1537431852
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myanon/package.nix b/pkgs/by-name/my/myanon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +  installPhase = ''
> +    make install
> +  '';
> +
> +  meta = with lib; {
> +    description = "Myanon is a mysqldump anonymizer, reading a dump from stdin, and producing on the fly an anonymized version to stdout.";
> +    mainProgram = "myanon";

Oh sorry you're right on this point :) please ignore my remark about it!
