From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Tue, 25 Feb 2025 18:30:55 +0000
Message-ID: <381196.c2682937141@nixpkgs.nixlore.dev>
In-Reply-To: <381196@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#issuecomment-2682937141
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `element-desktop` having updated to a `node-gyp` version in it's `yarn.lock` which resolves to a github URL, this seems to be currently blocked until `fixup-yarn-lock` can handle this case.
See https://raw.githubusercontent.com/element-hq/element-desktop/refs/heads/develop/yarn.lock `@electron/node-gyp` -> `resolved`
