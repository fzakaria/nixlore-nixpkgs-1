From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.premailer: drop nose dependency
Date: Mon, 14 Oct 2024 17:19:26 +0000
Message-ID: <330702.c2411833687@nixpkgs.nixlore.dev>
In-Reply-To: <330702@nixpkgs.nixlore.dev>
References: <330702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330702#issuecomment-2411833687
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'll be best to drop, since the project seems inactive and there are multiple PRs trying to fix support for py3.10+ which haven't been merged, and no PRs attempting to fix the lxml issue, which just creates a hassle moving forward. Will submit a new PR dropping the package.
