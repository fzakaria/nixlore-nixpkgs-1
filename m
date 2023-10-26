From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Thu, 26 Oct 2023 09:38:19 +0000
Message-ID: <263295.r1699159840@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#pullrequestreview-1699159840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'd be responsible for others' data loss because their backup script stopped working, as `rsync` disappeared.

We can't silently remove packages, and I don't think doing it loudly (whatever that is) is worth the annoyance for something as minor as this.

`defaultPackages`' purpose iirc is exactly to be able to opt out of these packages without breaking existing configurations.
