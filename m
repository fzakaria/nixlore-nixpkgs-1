From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: disable automatic updates
Date: Tue, 20 Feb 2024 02:24:35 +0000
Message-ID: <289214.r1889390743@nixpkgs.nixlore.dev>
In-Reply-To: <289214@nixpkgs.nixlore.dev>
References: <289214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289214#pullrequestreview-1889390743
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would probably add this to the `disableFeatures` list on line 91, rather than adding a new flag in fixup.
