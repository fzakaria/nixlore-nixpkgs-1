From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 5.5.1 -> 5.12.2
Date: Thu, 11 Jul 2024 03:56:52 +0000
Message-ID: <320566.c2221971742@nixpkgs.nixlore.dev>
In-Reply-To: <320566@nixpkgs.nixlore.dev>
References: <320566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320566#issuecomment-2221971742
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, something went wrong in my builder. Looks fine now.

@RossComputerGuy this still uses LLVM 9 toolchain (provided by upstream repo), could you take a look?
