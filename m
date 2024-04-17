From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.3 -> 1.0.0-beta.4
Date: Wed, 17 Apr 2024 09:21:14 +0000
Message-ID: <304747.c2060804597@nixpkgs.nixlore.dev>
In-Reply-To: <304747@nixpkgs.nixlore.dev>
References: <304747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304747#issuecomment-2060804597
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes ideally, that is where the packages will be in the future.

I just moved it.

> Very selfish question, how close are we to stable on this package ?
> (just curiosity, I want to try it when it's stable, so no worries if
> it takes time).

There are few remaining issues for the final v1:

- Replace `imap` crate by `imap-flow`

- Improve local email support

- Implement the thread view

Also I need more users and more feedback, to see how the tool behaves in
the real world. I would say that the core tool is stable and safe to
use, except the sync feature which is still in beta. You can definitely
use it to connect to your IMAP server and interact with it.
