From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Wed, 02 Jul 2025 12:41:50 +0000
Message-ID: <421740.c3027730464@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#issuecomment-3027730464
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you so much for picking this up! Looks good to me at a glance, but I'll give the package maintainer a chance to comment. Want to also change all the packages currently overriding libxml2 to use this?

Thanks, but I want to address those packages in separate PRs. My reason is I'm planning to do other refactoring changes for those packages, and including those changes here would be too much for reviewers and probably delay getting this core change merged
