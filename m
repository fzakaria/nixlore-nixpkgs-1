From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: support cross compilation
Date: Wed, 22 Nov 2023 12:44:37 +0000
Message-ID: <269169.r1744296299@nixpkgs.nixlore.dev>
In-Reply-To: <269169@nixpkgs.nixlore.dev>
References: <269169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269169#pullrequestreview-1744296299
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this was added to ostree to work around a bug with clang 7: https://github.com/ostreedev/ostree/commit/fd8795f3874d623db7a82bec56904648fe2c1eb7

Maybe that fix isn't required anymore and this could also be fixed by removing the statement:
```
--replace "INTROSPECTION_SCANNER_ENV" "# DISABLED"
```
