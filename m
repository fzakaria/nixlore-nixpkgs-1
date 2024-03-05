From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.apispec: 6.4.0 -> 6.5.0
Date: Tue, 05 Mar 2024 09:18:04 +0000
Message-ID: <293459.c1978294756@nixpkgs.nixlore.dev>
In-Reply-To: <293459@nixpkgs.nixlore.dev>
References: <293459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293459#issuecomment-1978294756
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 293459` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.flask-appbuilder
- python311Packages.flask-appbuilder.dist
- python312Packages.aiohttp-apispec
- python312Packages.aiohttp-apispec.dist
- python312Packages.localstack
- python312Packages.localstack.dist
- python312Packages.pyipv8
- python312Packages.pyipv8.dist

  2 packages failed to build:

- localstack (python311Packages.localstack)
- localstack.dist (python311Packages.localstack.dist)

  13 packages built:

- python311Packages.aiohttp-apispec
- python311Packages.aiohttp-apispec.dist
- python311Packages.apispec
- python311Packages.apispec-webframeworks
- python311Packages.apispec-webframeworks.dist
- python311Packages.apispec.dist
- python311Packages.pyipv8
- python311Packages.pyipv8.dist
- python312Packages.apispec
- python312Packages.apispec-webframeworks
- python312Packages.apispec-webframeworks.dist
- python312Packages.apispec.dist
- tribler
