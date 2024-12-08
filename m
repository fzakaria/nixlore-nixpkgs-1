From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dprint: enable doCheck with some skips
Date: Sun, 08 Dec 2024 00:58:07 +0000
Message-ID: <362498.c2525364456@nixpkgs.nixlore.dev>
In-Reply-To: <362498@nixpkgs.nixlore.dev>
References: <362498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362498#issuecomment-2525364456
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>commit needs to be

```console
git log --oneline --perl-regexp --grep='^\S+: add \S+ as (a )?maintainer\b' | head -1000 | ruby -e 'p STDIN.map{ |line| /\b(my)?self\b/.match?(line) }.tally'
{false=>858, true=>142}
```

Agreed!
