From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Wed, 03 Jul 2024 18:54:28 +0000
Message-ID: <323958.r2156964749@nixpkgs.nixlore.dev>
In-Reply-To: <323958@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#pullrequestreview-2156964749
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that it's an open-source project, I suggest renaming this package to `paperlib-bin` and leaving space for the source-built package available for all platforms. `name = "paperlib";` should be kept unchanged.
