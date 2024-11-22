From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Fri, 22 Nov 2024 07:33:26 +0000
Message-ID: <357681.c2493060328@nixpkgs.nixlore.dev>
In-Reply-To: <357681@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#issuecomment-2493060328
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After sleeping on it, my favorite so far is definitely `fallback`:

```nix
lib.fallback foo.bar.baz "default"
``` 

I read it as: fallback `foo.bar.baz` on `"default"`. I don't feel like it lacks bias.
