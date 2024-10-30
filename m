From: "nixith" <nixith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perlless profile conflicts with apparmor
Date: Wed, 30 Oct 2024 17:00:38 +0000
Message-ID: <301809.c2447815862@nixpkgs.nixlore.dev>
In-Reply-To: <301809@nixpkgs.nixlore.dev>
References: <301809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301809#issuecomment-2447815862
X-GitHub-Login: nixith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for app armor specifically the regex could also be adjusted too `(?<!abstractions\/)perl` as a negative lookbehind, or we could look specifically for `bin/perl` instead
