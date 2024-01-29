From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Mon, 29 Jan 2024 15:00:59 +0000
Message-ID: <283860.c1914873366@nixpkgs.nixlore.dev>
In-Reply-To: <283860@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#issuecomment-1914873366
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasbergman I think it's fine to add it now.

I would make the same suggestion about using something like `lib.concatMapStringSep " " (flag: "--add-flags ${lib.escapeShellArg arg}") jvmFlags;`.

I would also rename the commit to `moneydance: add 'jvmFlags'`.
