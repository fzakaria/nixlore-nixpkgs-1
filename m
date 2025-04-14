From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins: init at 2.4.0
Date: Mon, 14 Apr 2025 18:44:37 +0000
Message-ID: <398620.c2802632533@nixpkgs.nixlore.dev>
In-Reply-To: <398620@nixpkgs.nixlore.dev>
References: <398620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398620#issuecomment-2802632533
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per edit, I've removed `buildstream-plugins` as a default propagated dependency of Buildstream, as Buildstream projects don't always use `buildstream-plugins`, it makes sense to add a optional argument (by default false) which optionally makes `buildstream-plugins` a `propagatedBuildInput` to Buildstream.

Happy for reviews.
