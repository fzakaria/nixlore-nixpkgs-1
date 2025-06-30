From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nodejs_20: 20.19.2 -> 20.19.3
Date: Mon, 30 Jun 2025 08:55:30 +0000
Message-ID: <421161.c3018339452@nixpkgs.nixlore.dev>
In-Reply-To: <421161@nixpkgs.nixlore.dev>
References: <421161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421161#issuecomment-3018339452
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421161`
Commit: `b251558c637a8c3f87fe511feb9932030049756d`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- bitwarden-cli

  :white_check_mark: 35 packages built:

- balena-cli
- base16-builder
- bitwarden-desktop
- claude-code
- clever-tools
- corepack_20
- dashy-ui
- devcontainer
- ethercalc
- github-runner
- httptoolkit
- httptoolkit-server
- isso
- isso.dist
- isso.doc
- jellyfin
- jellyfin-media-player
- jellyfin-web
- lemmy-ui
- math-preview
- mealie
- mealie.dist
- meshcentral
- netlify-cli
- nodejs-slim_20
- nodejs-slim_20.dev
- nodejs-slim_20.libv8
- nodejs_20
- nodejs_20.dev
- nodejs_20.libv8
- rqbit
- send
- snyk
- tandoor-recipes
- whitebophir

---

Error logs: `aarch64-darwin`

bitwarden-cli
<pre>npm error    23 | struct _LIBCPP_TEMPLATE_VIS char_traits;
npm error       |                             ^
npm error 9 errors generated.
npm error make: *** [argon2.target.mk:138: Release/obj.target/argon2/argon2.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/private/tmp/nix-build-bitwarden-cli-2025.4.0.drv-0/source/node_modules/node-gyp/lib/build.js:216:23)
npm error gyp ERR! System Darwin 24.5.0
npm error gyp ERR! command "/nix/store/y0lxc3adrmk8dqsbljj945xk7g8crxif-nodejs-20.19.3/bin/node" "/private/tmp/nix-build-bitwarden-cli-2025.4.0.drv-0/source/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
npm error gyp ERR! cwd /private/tmp/nix-build-bitwarden-cli-2025.4.0.drv-0/source/node_modules/argon2
npm error gyp ERR! node -v v20.19.3
npm error gyp ERR! node-gyp -v v10.3.1
npm error gyp ERR! not ok
npm verbose cwd /private/tmp/nix-build-bitwarden-cli-2025.4.0.drv-0/source
npm verbose os Darwin 24.5.0
npm verbose node v20.19.3
npm verbose npm  v10.8.2
npm verbose exit 1
npm verbose code 1
npm error A complete log of this run can be found in: /private/tmp/nix-build-bitwarden-cli-2025.4.0.drv-0/cache/_logs/2025-06-30T08_16_36_162Z-debug-0.log</pre>
