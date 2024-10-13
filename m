From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/meta: add platform constraints algebra
Date: Sun, 13 Oct 2024 12:29:08 +0000
Message-ID: <348238.c2408960674@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238#issuecomment-2408960674
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit I just pushed will be made redundant in a follow-up but I want to see ofBorg eval perf because @adisbladis suggested that even seemingly tiny changes can have an immense impact there because this is on the hot path for all packages.
