From: "madeddie" <madeddie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhue-cli: init at 0.18
Date: Tue, 06 May 2025 18:33:58 +0000
Message-ID: <402853.c2855549337@nixpkgs.nixlore.dev>
In-Reply-To: <402853@nixpkgs.nixlore.dev>
References: <402853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402853#issuecomment-2855549337
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient I'm very new to the Nix ecosystem, so maybe you can help me with this question. openhue-cli is built on https://github.com/openhue/openhue-go, would it make sense to package that into nixpkgs and then refer to that to build openhue-cli? I've not done a lot of investigation into pulling depdencies into nixpkgs.
