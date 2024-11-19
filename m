From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Tue, 19 Nov 2024 20:25:32 +0000
Message-ID: <352277.c2486680458@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2486680458
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulled those `broken` commits out that I created separate PRs to handle in master. I was gonna break out the hooks -> nativeCheckInputs change... but it's a mass rebuild change that would have to target staging, as well. So, unless this sits for a long time, it doesn't really speed anything up.
