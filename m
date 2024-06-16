From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Sun, 16 Jun 2024 16:26:46 +0000
Message-ID: <319516.c2171761995@nixpkgs.nixlore.dev>
In-Reply-To: <319516@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#issuecomment-2171761995
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind adding a point to the release notes? Something like this maybe?
```
- `wstunnel` has had a major version upgrade that entailed rewriting the program in rust.
  The module was updated to accomodate for breaking changes without breaking the module API,
  but be aware that arguments listed in `services.wstunnel.{clients,servers}.<name>.extraArgs`
  might have been removed or modified upstream.
```
