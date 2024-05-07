From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Tue, 07 May 2024 17:10:58 +0000
Message-ID: <286496.r2043755757@nixpkgs.nixlore.dev>
In-Reply-To: <286496@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#pullrequestreview-2043755757
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should squash the commits in such a way that every package gets a single `init` commit, and the order of commits is such that Nixpkgs is able to evaluate correctly after every commit.

Other then that, looks good to me.
