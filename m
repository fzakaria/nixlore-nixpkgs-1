From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] common-updater-scripts: add allowedVersions parameter
Date: Tue, 25 Jun 2024 22:49:38 +0000
Message-ID: <322284.c2190127682@nixpkgs.nixlore.dev>
In-Reply-To: <322284@nixpkgs.nixlore.dev>
References: <322284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322284#issuecomment-2190127682
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are all negative lookaheads; I wonder why they didn't use `ignoredVersions`. @fgaz, am I missing something?
