From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_anki_25.02.5_=E2=86=92_25.07?=
Date: Fri, 11 Jul 2025 15:41:56 +0000
Message-ID: <422471.c3062794027@nixpkgs.nixlore.dev>
In-Reply-To: <422471@nixpkgs.nixlore.dev>
References: <422471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422471#issuecomment-3062794027
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `uv sync` indeed downloads platform-specific wheels.

It looks like pretty much just now upstream added a flag to explicitly specify the platform, which should hopefully make our life easier there: https://github.com/astral-sh/uv/issues/14273

They seem to tag releases pretty liberally, so for now I'll wait on them to tag a release w/ the above `--python-platform` flag, update nixpkgs's uv, and then open an anki PR.
