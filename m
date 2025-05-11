From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: set SOURCE_DATE_EPOCH if the file exists
Date: Sun, 11 May 2025 07:58:05 +0000
Message-ID: <405533.c2869615844@nixpkgs.nixlore.dev>
In-Reply-To: <405533@nixpkgs.nixlore.dev>
References: <405533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405533#issuecomment-2869615844
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either way is fine with me.
I chose this Nix-layer branching because I feel that branching in Bash can make it harder to notice when some code is no longer needed, so it might stay around longer than it should.
For example https://github.com/NixOS/nixpkgs/pull/400564/files#diff-1205fbe1629d11896d8a36ee90fed97d79b6dbdf568bf4201483cdcf62a88318L247-R247
