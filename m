From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] taler: 0.14 -> 1.0
Date: Wed, 14 May 2025 08:55:16 +0000
Message-ID: <406967.c2879377151@nixpkgs.nixlore.dev>
In-Reply-To: <406967@nixpkgs.nixlore.dev>
References: <406967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406967#issuecomment-2879377151
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

taler-typescript-core fails to get `src` with this error: [full log](https://paste.fliegendewurst.eu/eXWcNb.log)

```
fatal: Not a valid object name 
Unrecognized git object type: 
Unable to checkout refs/tags/v1.0.0 from https://git.taler.net/taler-typescript-core.git.
```
Same error for several others
