From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Tue, 03 Dec 2024 00:32:42 +0000
Message-ID: <359898.r2474217865@nixpkgs.nixlore.dev>
In-Reply-To: <359898@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#pullrequestreview-2474217865
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. The 'type annotations' are kind of a headache because there's no real grammar (or checker, of course) for them so they're all ad-hoc and inconsistent. The old style is what was standard when I wrote this, but looking at the manual now I'm seeing other examples of this style. (None on more than one line, but they really should be split up a bit like this.)

Reviewed-by: 9999years <9999years@users.noreply.github.com>
