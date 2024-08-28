From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty
Date: Wed, 28 Aug 2024 22:20:45 +0000
Message-ID: <312692.c2316343570@nixpkgs.nixlore.dev>
In-Reply-To: <312692@nixpkgs.nixlore.dev>
References: <312692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312692#issuecomment-2316343570
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this solved the issue for me: https://github.com/NixOS/nixpkgs/commit/ac82f35bab9b764c0967abd874c9a766ebcffd22

I don't know if it's a good idea to proliferate these test skips though.
