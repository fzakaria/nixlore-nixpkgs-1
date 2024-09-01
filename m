From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [24.05 backport] nodejs changes
Date: Sun, 01 Sep 2024 13:41:19 +0000
Message-ID: <336570.r2274384639@nixpkgs.nixlore.dev>
In-Reply-To: <336570@nixpkgs.nixlore.dev>
References: <336570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336570#pullrequestreview-2274384639
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> note that we’d also need #337360 as a followup fix

Given the significant changes to the build-system and the fact that there is in fact fall-out already, I'd like to raise the question whether it's actually a good idea to backport all of that.

Would it be an option to just backport the bumps and bugfixes (if any?)
