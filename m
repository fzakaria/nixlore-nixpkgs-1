From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 2023.12.2 -> 2023.12.3
Date: Sat, 16 Dec 2023 11:22:55 +0000
Message-ID: <274334.c1858794003@nixpkgs.nixlore.dev>
In-Reply-To: <274334@nixpkgs.nixlore.dev>
References: <274334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274334#issuecomment-1858794003
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that all tests are passing as [aioesphomeapi 21.0.0](https://github.com/NixOS/nixpkgs/pull/274065/commits/ae17adee6f671384d658ec1f16b94a04977ccc2e) as in `master`. I guess that there are no unit tests present and the failure can only be detect by actually running the scanner.
