From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpinyin: replace db with kyotocabinet for reproducibility
Date: Fri, 18 Apr 2025 08:18:12 +0000
Message-ID: <398909.c2814895714@nixpkgs.nixlore.dev>
In-Reply-To: <398909@nixpkgs.nixlore.dev>
References: <398909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398909#issuecomment-2814895714
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems a migration tool is needed to migrate the user data. [libpinyin/libpinyin#51](https://github.com/libpinyin/libpinyin/issues/51)

does libpinyin use any database files except those that are generated as part of the build? If it only uses those that are generated as part of the build then no migration might be necessary.
