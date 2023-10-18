From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `mkPackageOption`
Date: Wed, 18 Oct 2023 22:38:48 +0000
Message-ID: <261702.c1769511818@nixpkgs.nixlore.dev>
In-Reply-To: <261702@nixpkgs.nixlore.dev>
References: <261702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261702#issuecomment-1769511818
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready for reviews. I don't think I'll be changing it much more apart from review comments.

If it doesn't get merged within 23.11 feature freeze, I'll swap all the `mkPackageOptionMD`s to their `mkPackageOption` variant, but for now I think I'll just keep it as is, since we'll need another treewide PR to convert the others back anyway.
