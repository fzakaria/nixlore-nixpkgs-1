From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-gyp: 10.2.0 -> 10.3.1
Date: Wed, 04 Dec 2024 07:51:53 +0000
Message-ID: <361544.c2516445558@nixpkgs.nixlore.dev>
In-Reply-To: <361544@nixpkgs.nixlore.dev>
References: <361544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361544#issuecomment-2516445558
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with nixpkgs-review for aarch64-darwin results in multiple packages failing to build with something like this:

```
sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
```

This also happens on master, so not related to the update, but might still be worth looking into?
