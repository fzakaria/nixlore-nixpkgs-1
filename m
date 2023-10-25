From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-23.05] electron_{22,24}-bin: Mark EOL"
Date: Wed, 25 Oct 2023 20:15:04 +0000
Message-ID: <263231.c1779986690@nixpkgs.nixlore.dev>
In-Reply-To: <263231@nixpkgs.nixlore.dev>
References: <263231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263231#issuecomment-1779986690
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main difference/purpose between stable NixOS and frozen commit is exactly in security updates.

Agree for the most part. But if that "security update" breaks stable software but does not address any actual CVE, I don't think it can be considered a security update. If we were dealing with an actual CVE then I would have spent the time to fix Bitwarden (and other packages if any) instead of opening a revert PR.



> Theoretically what I see a "clean" option is to defer this until an actual security issue is known and hope it won't happen (before 23.05 EOL). But will "we" even know when it happens?

Don't we have a process to flag CVEs against our packages? 🤔
