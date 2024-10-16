From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.62.1 -> 1.66.1
Date: Wed, 16 Oct 2024 13:26:54 +0000
Message-ID: <338875.c2416840202@nixpkgs.nixlore.dev>
In-Reply-To: <338875@nixpkgs.nixlore.dev>
References: <338875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338875#issuecomment-2416840202
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you forgot `python312Packages.grpcio`, it's sitting at 1.64.1
this, unfortunately, makes it incompatible with grpcio-tools
so files generated with grpcio-tools 1.66 _cannot_ be used by grpcio 1.64
