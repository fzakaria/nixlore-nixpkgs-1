From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fontbakery: fix build failures
Date: Mon, 01 Apr 2024 02:48:59 +0000
Message-ID: <300400.c2029067738@nixpkgs.nixlore.dev>
In-Reply-To: <300400@nixpkgs.nixlore.dev>
References: <300400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300400#issuecomment-2029067738
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record, the build failures reported by `nixpkgs-review` are on Python 3.12, due to an unrelated build failure in `openstep-plist`. It's failing on `master` also. The Python 3.11 builds are successful.
