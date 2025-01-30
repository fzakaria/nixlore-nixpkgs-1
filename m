From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] g3proxy: init at 1.10.4
Date: Thu, 30 Jan 2025 18:32:31 +0000
Message-ID: <378059.rc1936104960@nixpkgs.nixlore.dev>
In-Reply-To: <378059.patch.b8165b6bbaee@nixpkgs.nixlore.dev>
References: <378059@nixpkgs.nixlore.dev> <378059.patch.b8165b6bbaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378059#discussion_r1936104960
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g3/g3proxy/package.nix b/pkgs/by-name/g3/g3proxy/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bytedance";
> +    repo = "g3";
> +    rev = "g3proxy-${version}";
> +    hash = "sha256-uafKYyzjGdtC+oMJG1wWOvgkSht/wTOzyODcPoTfOnU=";
> +  };
> +
> +  cargoHash = "sha256-YQxhzA5sGSIN9GMyzYYA8M1Cp1GA3km+r/A05YqeH2I=";

`useFetchCargoVendor = true;`
