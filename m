From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protoc-gen-grpc-java-bin: init at 1.70.0
Date: Wed, 30 Jul 2025 13:47:32 +0000
Message-ID: <382872.c3136433262@nixpkgs.nixlore.dev>
In-Reply-To: <382872@nixpkgs.nixlore.dev>
References: <382872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382872#issuecomment-3136433262
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, there already is `protoc-gen-grpc-java` which I introduced in #415329

Is there any particular reason why it does no fit? It looks to me like this PR just redoes the same thing. Maybe you've missed the package due to it not (yet) backported to 25.05.
