From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport release-23.05] electron_{22,24}-bin: Mark EOL"
Date: Wed, 25 Oct 2023 15:30:04 +0000
Message-ID: <263231.c1779540076@nixpkgs.nixlore.dev>
In-Reply-To: <263231@nixpkgs.nixlore.dev>
References: <263231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263231#issuecomment-1779540076
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion. Yes, I meant that 23.05 is EOL in about two months. I understand that Electron 24 is EOL and that's a security risk but disallowing it on the 23.05 branch has blocked packages that are depending on it. I think we should merge this to unblock those packages (again it's stable so why mess with it).
