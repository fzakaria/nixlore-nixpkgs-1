From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.anonymizer: init at 1.3.1; add me & osnyx to flyingcircus team
Date: Wed, 13 Mar 2024 15:19:43 +0000
Message-ID: <292533.c1994647023@nixpkgs.nixlore.dev>
In-Reply-To: <292533@nixpkgs.nixlore.dev>
References: <292533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292533#issuecomment-1994647023
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed another commit which adds the `pg_dump_anon` program. This can be used on a remote database, i.e. without the extension part, hence the new package. I decided against using multiple outputs here since it's a Go package and the Go builder doesn't seem composable, so I'd have to split up the build processes anyways.

Also extended the test to make sure the program does what it advertises, providing database dumps, but with data being anonymized.

cc @leona-ya @osnyx
