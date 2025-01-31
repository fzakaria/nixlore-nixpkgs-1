From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pypdfium2: Fix incorrect hash
Date: Fri, 31 Jan 2025 01:30:19 +0000
Message-ID: <378156.c2626095174@nixpkgs.nixlore.dev>
In-Reply-To: <378156@nixpkgs.nixlore.dev>
References: <378156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378156#issuecomment-2626095174
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that I erroneously refer to a branch, not a tag, so it can change. (I didn't realize that.) We will probably have to pin a particular revision.
