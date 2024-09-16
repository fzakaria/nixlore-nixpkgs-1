From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emscripten missing some required npm dependencies for size optimizations
Date: Mon, 16 Sep 2024 16:40:46 +0000
Message-ID: <323598.c2353411125@nixpkgs.nixlore.dev>
In-Reply-To: <323598@nixpkgs.nixlore.dev>
References: <323598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323598#issuecomment-2353411125
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative workaround:
```
    -s MINIFY_HTML=0
```
This doesn't result in a huge binary.
