From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Add `pythonImportsCheckRecursive`
Date: Mon, 03 Jun 2024 18:43:23 +0000
Message-ID: <305128.c2145887000@nixpkgs.nixlore.dev>
In-Reply-To: <305128@nixpkgs.nixlore.dev>
References: <305128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305128#issuecomment-2145887000
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started using a different approach where I parse `RECORD` from the dist-info and ensure that every Python file is importable. This has the added benefit that you don't need to tell Nix which things to import. You only need to tell it which things to skip if your package has things that don't work.
