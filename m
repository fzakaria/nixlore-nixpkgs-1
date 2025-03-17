From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make `fetchNpmDeps` recursively look into all `package-lock.json` files in a project's root directory?
Date: Mon, 17 Mar 2025 22:50:39 +0000
Message-ID: <390507.c2731127442@nixpkgs.nixlore.dev>
In-Reply-To: <390507@nixpkgs.nixlore.dev>
References: <390507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390507#issuecomment-2731127442
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [build script](https://github.com/zotero/zotero/blob/7.0.13/js-build/build.js) calls [another script](https://github.com/zotero/zotero/blob/7.0.13/js-build/pdf-worker.js#L36) which runs `npm ci` within pdf-worker. You probably have to write separate expressions for those subpackages and then copy the build result into the tree.
