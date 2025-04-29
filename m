From: "bioball" <bioball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Tue, 29 Apr 2025 15:30:00 +0000
Message-ID: <402086.c2839351349@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2839351349
X-GitHub-Login: bioball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a way to verify that you're getting the right commit id when authoring the `package.nix`. But yes, `git rev-parse --short` is the right git command :)
