From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-core: fix cargoDeps hash
Date: Sun, 23 Jun 2024 14:42:35 +0000
Message-ID: <321960.c2185017278@nixpkgs.nixlore.dev>
In-Reply-To: <321960@nixpkgs.nixlore.dev>
References: <321960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321960#issuecomment-2185017278
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized this was caused by a regression in #320999 that I didn't have time to review.
