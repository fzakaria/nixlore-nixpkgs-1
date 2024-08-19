From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 15:44:16 +0000
Message-ID: <335579.c2296888171@nixpkgs.nixlore.dev>
In-Reply-To: <335579@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#issuecomment-2296888171
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one downside of the series file is that you can delete the entry in the series and orphan a patch file in the repository. Removing that possibility was one reason that this PR exists, as I understand it.

Perhaps it could error out if there are files in the directory not mentioned in the series file. That would be restrictive, and maybe we’d regret it down the line, but it’d be easier to loosen the constraint than to add it later.
