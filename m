From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Fri, 18 Jul 2025 23:23:24 +0000
Message-ID: <421740.c3091238226@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#issuecomment-3091238226
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any blockers? I feel like this has got enough reviews from enough people, including the package maintainer

Overall it is a refactor with python support removed and a new package, I feel like there's not much risk going forward with this as is

Note that there are packages on master with vulnerable, vendored libxml2 (2.13) libraries, which I'd love to start working on. However since the base of those future PRs could change at any time, I don't want to create extra work for myself
