From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix rarely occurring tar.xz decompression issues
Date: Mon, 12 Feb 2024 22:02:14 +0000
Message-ID: <286721.c1939667457@nixpkgs.nixlore.dev>
In-Reply-To: <286721@nixpkgs.nixlore.dev>
References: <286721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286721#issuecomment-1939667457
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this something that happens more often since #263446 has been merged?

Also, automatic backport to `staging-23.11` (from the `backport staging-23.11` label) won't work, because #263446 hasn't been backported either. Meaning this will result in a merge/cherry-pick-conflict.
