From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_latest-libre: 19812 -> 19835
Date: Tue, 01 Jul 2025 04:21:36 +0000
Message-ID: <418293.c3021701829@nixpkgs.nixlore.dev>
In-Reply-To: <418293@nixpkgs.nixlore.dev>
References: <418293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418293#issuecomment-3021701829
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've addressed the commit-splitting feedback, ran the update script which yielded a new revision, and ran the `nixosTests.kernel-generic.linux_libre` test which passed.
