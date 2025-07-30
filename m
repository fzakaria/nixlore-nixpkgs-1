From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protoc-gen-grpc-java-bin: init at 1.70.0
Date: Wed, 30 Jul 2025 13:50:32 +0000
Message-ID: <382872.c3136444136@nixpkgs.nixlore.dev>
In-Reply-To: <382872@nixpkgs.nixlore.dev>
References: <382872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382872#issuecomment-3136444136
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@albin-mullvad, with `protoc-gen-grpc-java` already being in nixpkgs unstable is there any reason why it's not sufficient? It may need backporting to 25.05 (just labeled it so that bot does create a backport PR), but it has been available in `nix{pkgs,os}-unstbale` since mid-June
