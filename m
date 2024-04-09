From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxManualConfig: Use a pure-Nix readConfig
Date: Tue, 09 Apr 2024 16:38:42 +0000
Message-ID: <302802.c2045629807@nixpkgs.nixlore.dev>
In-Reply-To: <302802@nixpkgs.nixlore.dev>
References: <302802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302802#issuecomment-2045629807
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, yes, i almost forgot. i just delegated string parsing to `builtins.fromJSON` which may or may not be a bad idea.... i think the string extraction regex should be correct, but the parsing may need some more care for people who have say quotes in cflags or something.
