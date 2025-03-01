From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: stop propagating wrapped tools
Date: Sat, 01 Mar 2025 07:48:07 +0000
Message-ID: <385933.r2652339776@nixpkgs.nixlore.dev>
In-Reply-To: <385933@nixpkgs.nixlore.dev>
References: <385933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385933#pullrequestreview-2652339776
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works, but the propagatedBuildInputs are mainly there for reverse-dependencies. ie, we should propagate the correct Python, to the packages that depend on UWSM.

But as currently uwsm is a leaf package, this shouldn't even be a concern.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
