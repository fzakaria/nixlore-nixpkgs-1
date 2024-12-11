From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clprover: move to by-name, windows and aarch compatability
Date: Wed, 11 Dec 2024 21:48:28 +0000
Message-ID: <345647.c2537264153@nixpkgs.nixlore.dev>
In-Reply-To: <345647@nixpkgs.nixlore.dev>
References: <345647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345647#issuecomment-2537264153
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux fails, other than that it looks good. Unfortunately ofborg is somewhat slow, so I often don't see the build results when checking on the PR again.

```
cc1plus: error: unknown value 'armv8' for '-march'
cc1plus: note: valid arguments are: armv8-a armv8.1-a armv8.2-a armv8.3-a armv8.4-a armv8.5-a armv8.6-a armv8.7-a armv8.8-a armv8-r armv9-a armv9.1-a armv9.2-a armv9.3-a native; did you mean 'armv8-a'?
```
