From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] src.meta.changelog
Date: Fri, 30 Aug 2024 17:26:34 +0000
Message-ID: <338366.c2322026149@nixpkgs.nixlore.dev>
In-Reply-To: <338366@nixpkgs.nixlore.dev>
References: <338366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338366#issuecomment-2322026149
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be the downside of having false-negative changelog URLs? Package can still override `meta.changelog` with its definition.

Or alternatively, if the stdenv patch is dropped, packages could opt-in with:
```
meta = {
  inherit (src.meta) changelog;
}
```
