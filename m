From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomrunner: 1.8.2 -> 1.8.3
Date: Sun, 08 Dec 2024 13:24:25 +0000
Message-ID: <363206.c2525879860@nixpkgs.nixlore.dev>
In-Reply-To: <363206@nixpkgs.nixlore.dev>
References: <363206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363206#issuecomment-2525879860
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get these errors on first launch:
```
[FAILURE] JsonValueCtx: Element /geometry/x is missing in options.json, using default value.
[FAILURE] JsonValueCtx: Element /geometry/y is missing in options.json, using default value.
```
But after that, it functions properly on all subsequent launches. Merging after ofborg eval.
