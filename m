From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-12-04
Date: Thu, 19 Dec 2024 10:28:21 +0000
Message-ID: <361878.c2553356857@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878#issuecomment-2553356857
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Observed a small failure on `python312Packages.freud` (that doesn't happen on `master`) when trying to build a certain Python environment from `staging-next`. The fix was clear and trivial so I pushed it straight to `staging-next`. I hope it's OK.
