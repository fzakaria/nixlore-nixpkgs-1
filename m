From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wike: fix gnome shell search integration
Date: Fri, 24 Jan 2025 16:02:20 +0000
Message-ID: <376292.r2573036368@nixpkgs.nixlore.dev>
In-Reply-To: <376292@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292#pullrequestreview-2573036368
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming that's because `patchPythonScript` seems to only patch in the correct Python path, rather than running `makeWrapper` -- which would mean it's missing some of the variables from `wrapGAppsHook`

Also: could the formatting changes here be removed? Files nowadays should be using `nixfmt-rfc-style` where possible, which it seems this was previously
