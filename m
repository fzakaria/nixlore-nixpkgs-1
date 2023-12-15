From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install postgreSQL extension pgTAP 1.3.1
Date: Fri, 15 Dec 2023 09:17:18 +0000
Message-ID: <272232.c1857540147@nixpkgs.nixlore.dev>
In-Reply-To: <272232@nixpkgs.nixlore.dev>
References: <272232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272232#issuecomment-1857540147
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reported the issue on the upstream project (https://github.com/theory/pgtap/issues/327) and I cannot install pgTAP 1.3.1 at all (even on Windows).

So if no one can make it work, then the problem is probably in the upstream project and we should revert back to pgTAP 1.3.0. This is why it would be nice if @marsam gives a feedback about whether or not he can install pgTAP 1.3.1 on NixOS since he is the one who worked on it, or anyone else attempting to use pgTAP 1.3.1 for that matter.
