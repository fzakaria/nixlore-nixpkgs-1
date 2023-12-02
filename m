From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerdns-admin: fix build
Date: Sat, 02 Dec 2023 16:11:01 +0000
Message-ID: <264232.c1837192192@nixpkgs.nixlore.dev>
In-Reply-To: <264232@nixpkgs.nixlore.dev>
References: <264232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264232#issuecomment-1837192192
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got around to update this PR. Now using patch files instead of search-and-replace (see the two new commits).
I tried again, but it seems like flask-seasurf does not support pytest.
