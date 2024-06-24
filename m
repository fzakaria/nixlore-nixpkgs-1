From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils: also move queries
Date: Mon, 24 Jun 2024 10:23:13 +0000
Message-ID: <321550.c2186207920@nixpkgs.nixlore.dev>
In-Reply-To: <321550@nixpkgs.nixlore.dev>
References: <321550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321550#issuecomment-2186207920
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto yes, the koka grammar. by accident I have prepared this: 
https://github.com/koka-lang/koka/discussions/559

```koka
fun main()
  // prints hello world
  println("Hello world!")
```

and here's an example you can put into a file `hello.kk`
