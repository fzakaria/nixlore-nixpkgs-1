From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli: 2.61.0 -> 2.62.0
Date: Tue, 09 Jul 2024 15:31:02 +0000
Message-ID: <325772.c2218026763@nixpkgs.nixlore.dev>
In-Reply-To: <325772@nixpkgs.nixlore.dev>
References: <325772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325772#issuecomment-2218026763
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe these pins should be removed. And any error in dependency (like missing package) should be corrected.

@superherointj Sounds like a good idea to re-check if those pins are necessary, but that would be more of a refactoring than part of this update and should go into a separate PR.
