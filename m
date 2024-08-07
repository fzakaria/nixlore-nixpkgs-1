From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: mention nixf-tidy in contributing guide
Date: Wed, 07 Aug 2024 13:55:34 +0000
Message-ID: <332695.c2273539368@nixpkgs.nixlore.dev>
In-Reply-To: <332695@nixpkgs.nixlore.dev>
References: <332695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332695#issuecomment-2273539368
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll write a wrapper around nixf-tidy

Thanks! Such a wrapper could be implementing https://github.com/numtide/treefmt/blob/main/docs/formatter-spec.md, rather than reading contents from stdin - which should make it compatible with `treefmt`.
