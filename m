From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: add passthru tests
Date: Sat, 27 Apr 2024 10:59:13 +0000
Message-ID: <306054.c2080452039@nixpkgs.nixlore.dev>
In-Reply-To: <306054@nixpkgs.nixlore.dev>
References: <306054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306054#issuecomment-2080452039
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Cannot nix-instantiate `qtile.passthru.tests' because:
> error: attribute 'tests' in selection path 'qtile.passthru.tests' not found
> ```
> 
> I have no idea...

Use `qtile-unwrapped`
