From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Tue, 29 Jul 2025 03:48:23 +0000
Message-ID: <422311.c3130546886@nixpkgs.nixlore.dev>
In-Reply-To: <422311@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#issuecomment-3130546886
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does `patsh` already solve the cross build issue?

yup, `patchShebangs` (default hook, gets run in fixupPhase) doesn't detect the target Bash, but Patsh does
