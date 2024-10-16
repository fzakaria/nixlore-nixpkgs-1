From: "scraptux" <scraptux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] grpc: add coments about updating related python packages for compatibility
Date: Wed, 16 Oct 2024 16:24:36 +0000
Message-ID: <349050.c2417319902@nixpkgs.nixlore.dev>
In-Reply-To: <349050@nixpkgs.nixlore.dev>
References: <349050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349050#issuecomment-2417319902
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest, actually upgrading all grpc python packages at once.


So the additional packages not mentioned in the comment (including your commit) would be:

- pythonPackages.grpcio-testing
- pythonPackages.grpcio-channelz
- pythonPackages.grpcio-reflection
- pythonPackages.grpcio-health-checking


Its probably also a good idea to add 'noupdate' to these packages so that r-ryantm doesn't update them individually.
