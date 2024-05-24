From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: uniqify files by inode number before stripping
Date: Fri, 24 May 2024 19:41:05 +0000
Message-ID: <314175.c2130247901@nixpkgs.nixlore.dev>
In-Reply-To: <314175@nixpkgs.nixlore.dev>
References: <314175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314175#issuecomment-2130247901
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I understand this, is that possibly other store paths might also be affected by this, not just mesa, if they use hardlinks and stripping strips in parallell from two places.
