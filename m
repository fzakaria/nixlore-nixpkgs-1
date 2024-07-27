From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: add SRI hash support to dotnet packages
Date: Sat, 27 Jul 2024 21:03:31 +0000
Message-ID: <324526.c2254253807@nixpkgs.nixlore.dev>
In-Reply-To: <324526@nixpkgs.nixlore.dev>
References: <324526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324526#issuecomment-2254253807
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this seems like a purely additive change, could it be backported to 24.05?
It would help with backporting updates of other dotnet packages which switch to the SRI hash type.
