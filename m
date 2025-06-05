From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "typescript: 5.8.2 -> 5.8.3"
Date: Thu, 05 Jun 2025 19:15:18 +0000
Message-ID: <414309.c2945790051@nixpkgs.nixlore.dev>
In-Reply-To: <414309@nixpkgs.nixlore.dev>
References: <414309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414309#issuecomment-2945790051
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comment.

>Lockfile will likely be removed in the next bump if upstream fixes it.

However, I'm not confident in the upstream project's lockfile maintenance policy. They haven't released patch updates for this problem and suggest using npmjs. So, even if they fix the package-lock.json in the next release, the problem might reoccur.
