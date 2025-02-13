From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nrfconnect: 4.4.1 -> 5.1.0
Date: Thu, 13 Feb 2025 21:04:12 +0000
Message-ID: <381576.rc1955211130@nixpkgs.nixlore.dev>
In-Reply-To: <381576.rc1955169948@nixpkgs.nixlore.dev>
References: <381576@nixpkgs.nixlore.dev> <381576.rc1955169948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381576#discussion_r1955211130
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrfconnect/package.nix b/pkgs/by-name/nr/nrfconnect/package.nix
> @@ -2,18 +2,26 @@
> [...]
>    };
>  
> +  nrf-udef = fetchFromGitHub {
> +    owner = "NordicSemiconductor";
> +    repo = "nrf-udev";
> +    tag = "v1.0.1";
> +    hash = "sha256-bEIAsz9ZwX6RTzhv5/waFZ5a3KlnwX4kQs29+475zN0=";
> +  };

Woops, good catch! I updated the PR and removed the duplication.
