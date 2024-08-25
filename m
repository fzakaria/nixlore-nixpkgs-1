From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon package will break on next release due to change to yarn lockfile v2
Date: Sun, 25 Aug 2024 18:45:37 +0000
Message-ID: <277697.c2308955086@nixpkgs.nixlore.dev>
In-Reply-To: <277697@nixpkgs.nixlore.dev>
References: <277697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277697#issuecomment-2308955086
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any ideas on how to fix the error in the nodejs build? (The work of @Eisfunke was used)
```
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp info it worked if it ends with ok
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp info using node-gyp@10.0.1
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp info using node@20.15.1 | linux | x64
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp info find Python using Python version 3.12.4 found at "/nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/bin/python3"
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDOUT
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp http GET https://nodejs.org/download/release/v20.15.1/node-v20.15.1-headers.tar.gz
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp WARN install got an error, rolling back install
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! configure error
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! stack FetchError: request to https://nodejs.org/download/release/v20.15.1/node-v20.15.1-headers.tar.gz failed, reason: getaddrinfo EAI_AGAIN nodejs.org
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! stack at ClientRequest.<anonymous> (/build/source/node_modules/minipass-fetch/lib/index.js:130:14)
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! stack at ClientRequest.emit (node:events:519:28)
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! stack at _destroy (node:_http_client:880:13)
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! stack at onSocketNT (node:_http_client:900:5)
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! stack at process.processTicksAndRejections (node:internal/process/task_queues:83:21)
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! System Linux 6.6.46
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! command "/nix/store/v14k93caffbf0xz2g7bqr964grxxqlmj-nodejs-20.15.1/bin/node" "/build/source/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! cwd /build/source/node_modules/utf-8-validate
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! node -v v20.15.1
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! node-gyp -v v10.0.1
mastodon-modules-v4.3.0-beta.1> ➤ YN0000: │ utf-8-validate@npm:6.0.4 STDERR gyp ERR! not ok
```
