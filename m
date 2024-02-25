From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homepage-dashboard: support local icons
Date: Sun, 25 Feb 2024 10:01:34 +0000
Message-ID: <291208.r1899642727@nixpkgs.nixlore.dev>
In-Reply-To: <291208@nixpkgs.nixlore.dev>
References: <291208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291208#pullrequestreview-1899642727
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall this LGTM. I have one suggestion for consideration which is to *not* enable this by default.

Homepage can already use these icons when it's got an internet connection without bundling them -- it seems odd to bundle these for everyone all the time, when I'd assume that in most cases deployments won't be airgapped?

Making it `false` by default would ensure we're not needlessly shipping a whole bunch of png/svg files to every machine
