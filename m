From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhue-cli: init at 0.18
Date: Wed, 07 May 2025 00:33:43 +0000
Message-ID: <402853.c2856678675@nixpkgs.nixlore.dev>
In-Reply-To: <402853@nixpkgs.nixlore.dev>
References: <402853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402853#issuecomment-2856678675
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since go builder resolves dependencies automatically, I don't think it is required and most derivation using `buildGoModule` does not seem to try importing dependencies manually. That said, I am not a go expert, so I could be wrong :sweat_smile:
