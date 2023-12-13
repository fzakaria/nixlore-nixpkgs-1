From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.2.6 -> 1.2.7
Date: Wed, 13 Dec 2023 18:01:19 +0000
Message-ID: <271995.c1854460382@nixpkgs.nixlore.dev>
In-Reply-To: <271995@nixpkgs.nixlore.dev>
References: <271995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271995#issuecomment-1854460382
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing darwin tests seem to be the same as #267536 and apparently have been failing since 1.2.4 due to timestamps being off by exactly 1 second. I don't have a darwin machine available to investigate why this fails though, sorry.
