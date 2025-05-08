From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: init at 0.0.1-alpha.5
Date: Thu, 08 May 2025 18:00:01 +0000
Message-ID: <405281.c2863848150@nixpkgs.nixlore.dev>
In-Reply-To: <405281@nixpkgs.nixlore.dev>
References: <405281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405281#issuecomment-2863848150
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we backport package additions to stable (25.05)? If so, then my vote is on waiting for the release before addition, then potentially backport to 25.05 if branch-off comes before this is merged. If we *can't* backport package additions (only updates), then my vote would be on merging this now and later backporting the update to stable.
