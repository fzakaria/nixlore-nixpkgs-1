From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: init
Date: Mon, 06 Nov 2023 11:10:36 +0000
Message-ID: <264891.c1794583107@nixpkgs.nixlore.dev>
In-Reply-To: <264891@nixpkgs.nixlore.dev>
References: <264891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264891#issuecomment-1794583107
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gitTracked` should be a _consumer_ of the library rather than be part of it.
Its domain is git, not sets.

Please rename it to, say, `lib.git.trackedFileSet`.
