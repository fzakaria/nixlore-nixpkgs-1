From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] cargo-show-asm: 0.2.29 -> 0.2.30
Date: Mon, 12 Feb 2024 20:59:36 +0000
Message-ID: <288298.c1939567303@nixpkgs.nixlore.dev>
In-Reply-To: <288298@nixpkgs.nixlore.dev>
References: <288298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288298#issuecomment-1939567303
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we really backport this? 0.2.30 only has one change to add a new option, which is not a bug fix.

<https://github.com/pacak/cargo-show-asm/blob/0.2.30/Changelog.md>
> Add an option -c / --context to recursively include functions called from target as additional context
