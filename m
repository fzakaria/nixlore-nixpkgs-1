From: "iciclejj" <iciclejj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: missing manpages
Date: Wed, 10 Sep 2025 20:58:28 +0000
Message-ID: <359107.c3276532367@nixpkgs.nixlore.dev>
In-Reply-To: <359107@nixpkgs.nixlore.dev>
References: <359107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359107#issuecomment-3276532367
X-GitHub-Login: iciclejj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have been removed here https://github.com/NixOS/nixpkgs/pull/225309#issuecomment-1574399251, due to needing internet access.

Looks like the issue is fixed in docker 28, in https://github.com/docker/cli/commit/47775a8fa07a875dffef96609d78017b52d1fc79?
