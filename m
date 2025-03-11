From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: update boto and fsspec ecosystem
Date: Tue, 11 Mar 2025 15:51:48 +0000
Message-ID: <382202.c2714855711@nixpkgs.nixlore.dev>
In-Reply-To: <382202@nixpkgs.nixlore.dev>
References: <382202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382202#issuecomment-2714855711
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.boto3 update broke [`python3Packages.karton-core`](https://hydra.nixos.org/job/nixpkgs/staging-next/python312Packages.karton-core.x86_64-linux) because of https://github.com/CERT-Polska/karton/pull/270
/cc maintainers: @chivay + @fabaff

EDIT: this is close to nixpkgs master now; see PR  #386822
