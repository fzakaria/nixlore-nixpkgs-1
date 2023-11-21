From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gosimports: init at 0.3.8
Date: Tue, 21 Nov 2023 05:35:51 +0000
Message-ID: <268867.rc1400048747@nixpkgs.nixlore.dev>
In-Reply-To: <268867@nixpkgs.nixlore.dev>
References: <268867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268867#discussion_r1400048747
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gosimports/default.nix b/pkgs/development/tools/gosimports/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rinchsan/gosimports";

Can we please add a:
`mainProgram = "gosimports";`
