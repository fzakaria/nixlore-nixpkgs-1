From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Fri, 05 Apr 2024 09:33:39 +0000
Message-ID: <294988.c2039332231@nixpkgs.nixlore.dev>
In-Reply-To: <294988@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#issuecomment-2039332231
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think about removing the session marks and rewording?

Sounds great! How about introducing the new method directly, with a note block talking about the migration?

The existing approach could be mentioned as

```markdown
Prior to the [name-based package directories](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md),
the Python-application reference to a Python module was placed inside `all-packages.nix`.
```
