From: "joergdw" <joergdw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf-uaac: init at 4.28.0
Date: Tue, 15 Apr 2025 09:48:32 +0000
Message-ID: <398808.c2804477427@nixpkgs.nixlore.dev>
In-Reply-To: <398808@nixpkgs.nixlore.dev>
References: <398808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398808#issuecomment-2804477427
X-GitHub-Login: joergdw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, this PR seems to do _a lot_ more than described in the title

This is a three-step PR:
1. Edit pkgs/development/ruby-modules/with-packages/Gemfile (single line)
2. `./maintainers/scripts/update-ruby-packages`
3. `nix-shell --run treefmt`

And the result is, what you see here. As a side-effect, some gems get an update and some get a downgrade. Bundler figures it out.
