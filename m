From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] petsc: refactor inputs, configureFlags; add tests, petscPackages scope
Date: Wed, 26 Mar 2025 12:25:55 +0000
Message-ID: <392392.r2716977494@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392#pullrequestreview-2716977494
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That looks like a nice improvement. I wasn't aware of the existence of newScope but it looks like a good fit. I'm intrigued that all the config flags for include and lib dirs are not necessary anymore. LGTM. You should squash the commit, though :)
