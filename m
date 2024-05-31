From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.7.6 -> 2.8.4
Date: Fri, 31 May 2024 18:58:05 +0000
Message-ID: <316076.c2142822895@nixpkgs.nixlore.dev>
In-Reply-To: <316076@nixpkgs.nixlore.dev>
References: <316076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316076#issuecomment-2142822895
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI check fails because of a trailing comma and still missing the release note links in the commit message.

It's fine if you only change the CI check failure. I can squash-merge your commit and fix the commit message that way.
