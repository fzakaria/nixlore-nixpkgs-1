From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: init toSentenceCase
Date: Wed, 19 Feb 2025 10:23:15 +0000
Message-ID: <381802.r2626315370@nixpkgs.nixlore.dev>
In-Reply-To: <381802@nixpkgs.nixlore.dev>
References: <381802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381802#pullrequestreview-2626315370
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall lgtm for me.
 
I could also imagine another functions ontop like

```nix-repl
toCamelCase "foo_bar" 
=> fooBar
toPascalCase "foo_bar" 
=> FooBar
```
