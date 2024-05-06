From: "nokazn" <nokazn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: 0.34.4 -> 0.35.0
Date: Mon, 06 May 2024 09:53:19 +0000
Message-ID: <309436.r2040398840@nixpkgs.nixlore.dev>
In-Reply-To: <309436@nixpkgs.nixlore.dev>
References: <309436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309436#pullrequestreview-2040398840
X-GitHub-Login: nokazn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works fine in aarch64-darwin.

```sh
$ results/proto/bin/proto --version
proto 0.35.0

$ results/proto/bin/proto install node lts
Node.js 20.12.2 has been installed to ~/.proto/tools/node/20.12.2!
npm 10.5.0 has already been installed at ~/.proto/tools/npm/10.5.0

$ results/proto/bin/proto list node
20.12.2

$ results/proto/bin/proto uninstall node
✔ Purge all of Node.js at ~/.proto/tools/node? · yes
Purged Node.js

$  results/proto/bin/proto list node
No versions installed
```

Reviewed-by: nokazn <nokazn@users.noreply.github.com>
