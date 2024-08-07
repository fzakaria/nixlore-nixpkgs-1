From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: mention nixf-tidy in contributing guide
Date: Wed, 07 Aug 2024 14:24:04 +0000
Message-ID: <332695.c2273604063@nixpkgs.nixlore.dev>
In-Reply-To: <332695@nixpkgs.nixlore.dev>
References: <332695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332695#issuecomment-2273604063
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'll write a wrapper around nixf-tidy
> 
> Thanks! Such a wrapper could be implementing https://github.com/numtide/treefmt/blob/main/docs/formatter-spec.md, rather than reading contents from stdin - which should make it compatible with `treefmt`.

It is not a formatter but a *linter*, hmm, is it still benefitial to be compatible with `treefmt` in this case?
