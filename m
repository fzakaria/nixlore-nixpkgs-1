From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: add desktop entry & icon, enable wayland ime
Date: Sat, 24 Aug 2024 23:52:20 +0000
Message-ID: <337021.r2259027082@nixpkgs.nixlore.dev>
In-Reply-To: <337021@nixpkgs.nixlore.dev>
References: <337021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337021#pullrequestreview-2259027082
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There's no need to fetch the icon separately, since it's already fetched for `src` and copied into the build environment.

Also, using `pname` just for substitution is discouraged.
