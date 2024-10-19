From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-lang: init at 0.9.1
Date: Sat, 19 Oct 2024 04:41:55 +0000
Message-ID: <349128.rc1807184305@nixpkgs.nixlore.dev>
In-Reply-To: <349128.patch.ffcfc42d4435@nixpkgs.nixlore.dev>
References: <349128@nixpkgs.nixlore.dev> <349128.patch.ffcfc42d4435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349128#discussion_r1807184305
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-lang/package.nix b/pkgs/by-name/go/goose-lang/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  vendorHash = "sha256-HCJ8v3TSv4UrkOsRuENWVz5Z7zQ1UsOygx0Mo7MELzY=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {

please set `changelog`
