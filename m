From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minver: bump to 2.3.17
Date: Fri, 08 Nov 2024 20:52:42 +0000
Message-ID: <354586.r2424901032@nixpkgs.nixlore.dev>
In-Reply-To: <354586@nixpkgs.nixlore.dev>
References: <354586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354586#pullrequestreview-2424901032
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Technically this is a breaking change, *but* I think this is fine -- realistically, nobody is still evaluating Nixpkgs with 2.3.16 or below.

I can see arguments for and against a changelog entry, given we're just bumping to a patch version, so that's up to you.

Reviewed-by: winterqt <winterqt@users.noreply.github.com>
