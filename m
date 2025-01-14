From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: apply eventfd free patch
Date: Tue, 14 Jan 2025 11:16:08 +0000
Message-ID: <373692.c2589646488@nixpkgs.nixlore.dev>
In-Reply-To: <373692@nixpkgs.nixlore.dev>
References: <373692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373692#issuecomment-2589646488
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue we want to backport this to 24.11 asap, hence why I manually targeted `staging-next-24.11` in the other MR. But I can close it if there's disagreement.

Changed base to `staging` and rebased.

Edit: Ah `staging-next-24.11` is currently empty, so we can just automatically backport. All good then.
