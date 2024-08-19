From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.quickspec: Unmark broken
Date: Mon, 19 Aug 2024 10:30:42 +0000
Message-ID: <335548.c2296243425@nixpkgs.nixlore.dev>
In-Reply-To: <335548@nixpkgs.nixlore.dev>
References: <335548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335548#issuecomment-2296243425
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's one of those overrides which we regularly forget to remove. Maybe we can add an assert on the package version with a comment which tells us to remove the override?

The version assertion exists -- I just hid it on the `postPatch = ` line. :wink:
