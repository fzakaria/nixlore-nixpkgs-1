From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.swagger-spec-validator: 2.7.4 -> 3.0.4
Date: Mon, 04 Nov 2024 14:14:12 +0000
Message-ID: <353648.c2454827986@nixpkgs.nixlore.dev>
In-Reply-To: <353648@nixpkgs.nixlore.dev>
References: <353648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353648#issuecomment-2454827986
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 353648` at d7ad361d run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 3 packages marked as broken and skipped:

- powerdns-admin
- python311Packages.flask-appbuilder
- python312Packages.flask-appbuilder

  :x: 6 packages failed to build:

- localstack (python312Packages.localstack)
- python311Packages.aiohttp-apispec <https://gist.github.com/natsukium/f48f86fdbef88cc7386bd97718541af9>
- python311Packages.localstack
- python311Packages.pyipv8
- python312Packages.aiohttp-apispec <https://gist.github.com/natsukium/4841701b3e6f4bc8abe519ce71582e8e>
- python312Packages.pyipv8

  :white_check_mark: 11 packages built:

- python311Packages.apispec
- python311Packages.apispec-webframeworks
- python311Packages.bravado-core
- python311Packages.prance
- python311Packages.swagger-spec-validator
- python312Packages.apispec
- python312Packages.apispec-webframeworks
- python312Packages.bravado-core
- python312Packages.prance
- python312Packages.swagger-spec-validator
- wapiti

--------

Result of `nixpkgs-review pr 353648` at d7ad361d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 2 packages marked as broken and skipped:

- python311Packages.flask-appbuilder
- python312Packages.flask-appbuilder

  :x: 2 packages failed to build:

- localstack (python312Packages.localstack)
- python311Packages.localstack

  :white_check_mark: 18 packages built:

- authentik
- powerdns-admin
- python311Packages.aiohttp-apispec
- python311Packages.apispec
- python311Packages.apispec-webframeworks
- python311Packages.bravado-core
- python311Packages.prance
- python311Packages.pyipv8
- python311Packages.swagger-spec-validator
- python312Packages.aiohttp-apispec
- python312Packages.apispec
- python312Packages.apispec-webframeworks
- python312Packages.bravado-core
- python312Packages.prance
- python312Packages.pyipv8
- python312Packages.swagger-spec-validator
- tribler
- wapiti
