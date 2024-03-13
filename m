From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Wed, 13 Mar 2024 16:44:34 +0000
Message-ID: <293730.r1934698875@nixpkgs.nixlore.dev>
In-Reply-To: <293730@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#pullrequestreview-1934698875
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Suggest a trivial refactor (optional) to make the license easier to supply. Still approved.

Rationale: I was trying to test this package in CI but turns out it was non-trivial to supply the required license (e.g. it seems that one has to fetch it manually beforehand in a build script). This makes it easy to fetch the license from some URL that I can just `.override` to.

Reviewed-by: bryango <bryango@users.noreply.github.com>
