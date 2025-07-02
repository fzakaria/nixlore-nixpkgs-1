From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: use absolute path to bgfx data directory
Date: Wed, 02 Jul 2025 00:55:19 +0000
Message-ID: <421652.c3025961278@nixpkgs.nixlore.dev>
In-Reply-To: <421652@nixpkgs.nixlore.dev>
References: <421652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421652#issuecomment-3025961278
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc `mame` maintainers: @thiagokokada @DimitarNestorov

Does this look reasonable? I tried to mimic how the other `001-use-absolute-paths.diff` changes work, but I can't do the same "also look in the current directory" thing because the option only takes a single path.
