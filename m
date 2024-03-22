From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: init at 0.37.0
Date: Fri, 22 Mar 2024 21:42:52 +0000
Message-ID: <298088.c2015972979@nixpkgs.nixlore.dev>
In-Reply-To: <298088@nixpkgs.nixlore.dev>
References: <298088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298088#issuecomment-2015972979
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin:
```sh
opcua-commander> Running phase: buildPhase
opcua-commander> ✘ [ERROR] No loader is configured for ".node" files: node_modules/fsevents/fsevents.node
opcua-commander>     node_modules/fsevents/fsevents.js:13:23:
opcua-commander>       13 │ const Native = require("./fsevents.node");
opcua-commander>          ╵                        ~~~~~~~~~~~~~~~~~
opcua-commander> 1 error
```
