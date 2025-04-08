From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: Migrate to by-name
Date: Tue, 08 Apr 2025 15:43:45 +0000
Message-ID: <397136.r2750491397@nixpkgs.nixlore.dev>
In-Reply-To: <397136@nixpkgs.nixlore.dev>
References: <397136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397136#pullrequestreview-2750491397
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the Darwin change should be in a different commit from the move to `by-name` (this isn't atomic: there are two semantic changes here).
