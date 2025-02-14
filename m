From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: reorder and tidy build process
Date: Fri, 14 Feb 2025 18:59:13 +0000
Message-ID: <370888.c2660057174@nixpkgs.nixlore.dev>
In-Reply-To: <370888@nixpkgs.nixlore.dev>
References: <370888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370888#issuecomment-2660057174
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed that. Turns out my previous fix in 2b5899382f6cb897c8a48409c12a886a7fd66ac4 / #372784 was enough to get Git to build, but didn't actually fix the thing I thought it fixed.
