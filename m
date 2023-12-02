From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unreferenced patch files
Date: Sat, 02 Dec 2023 09:59:30 +0000
Message-ID: <271362.r1760849329@nixpkgs.nixlore.dev>
In-Reply-To: <271362@nixpkgs.nixlore.dev>
References: <271362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271362#pullrequestreview-1760849329
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I went through the file history of all the patches that were modified less than a year ago. Nearly all were just forgotten to remove when their reference was deleted. The gcc patches were moved and refactored recently (https://github.com/NixOS/nixpkgs/commit/911452ccbdea2285872936c5594a66cc5af7d4a5), I've verified they weren't referenced before. I'd say patches older than a year won't be missed if they're not referenced anywhere.

Reviewed-by: katexochen <katexochen@users.noreply.github.com>
