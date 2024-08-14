From: "RemcoSchrijver" <RemcoSchrijver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.nemosis: init at 3.7.0
Date: Wed, 14 Aug 2024 16:10:53 +0000
Message-ID: <326686.r2238635225@nixpkgs.nixlore.dev>
In-Reply-To: <326686@nixpkgs.nixlore.dev>
References: <326686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326686#pullrequestreview-2238635225
X-GitHub-Login: RemcoSchrijver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] source is fetched using the appropriate function

##### Possible improvements

n.a.

##### Comments

Nemosis looks good to me, however pyarrow seems to be deprecated in favour of pyarrow.feather?
Why include feather here?
