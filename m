From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitmoji broken
Date: Tue, 19 Dec 2023 17:39:02 +0000
Message-ID: <266783.c1863215166@nixpkgs.nixlore.dev>
In-Reply-To: <266783@nixpkgs.nixlore.dev>
References: <266783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266783#issuecomment-1863215166
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think https://www.npmjs.com/package/meow should be packaged to NixOS to make gitmoji work.

No, the dependency is already installed: `${gitmoji-cli}/lib/node_modules/gitmoji-cli/node_modules/meow` exists.

> ```
> Warning: To load an ES module, set "type": "module" in the package.json or use the .mjs extension.
> ```

The problem is that the derivation doesn't install `package.json`.
