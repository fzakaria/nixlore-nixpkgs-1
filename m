From: "nokazn" <nokazn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: 0.35.5 -> 0.36.0
Date: Fri, 07 Jun 2024 08:54:27 +0000
Message-ID: <317862.r2104017760@nixpkgs.nixlore.dev>
In-Reply-To: <317862@nixpkgs.nixlore.dev>
References: <317862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317862#pullrequestreview-2104017760
X-GitHub-Login: nokazn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works.

```sh
└❯ ./results/proto/bin/proto list node
No versions installed

└❯ ./results/proto/bin/proto install node lts
Node.js 20.14.0 has been installed to ~/.proto/tools/node/20.14.0!
npm 10.7.0 has already been installed at ~/.proto/tools/npm/10.7.0

└❯ ./results/proto/bin/proto list node
20.14.0

└❯ ./results/proto/bin/proto list npm
10.7.0

└❯ ./results/proto/bin/proto uninstall node
✔ Purge all of Node.js at ~/.proto/tools/node? · yes

Purged Node.js

└❯ ./results/proto/bin/proto list node
No versions installed
```

Reviewed-by: nokazn <nokazn@users.noreply.github.com>
