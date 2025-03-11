From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.3.4 -> 4.3.6
Date: Tue, 11 Mar 2025 11:12:46 +0000
Message-ID: <388668.c2713729497@nixpkgs.nixlore.dev>
In-Reply-To: <388668@nixpkgs.nixlore.dev>
References: <388668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388668#issuecomment-2713729497
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we need the bundler update. It builds without it. Also splitting and reorganising the PRs is not really worth it.

```
mastodon-init-dirs[911]: Activating bundler (~> 2.6) failed:
mastodon-init-dirs[911]: Could not find 'bundler' (~> 2.6) - did find: [bundler-2.5.22,bundler-2.5.22]
mastodon-init-dirs[911]: Checked in 'GEM_PATH=/nix/store/qbm02cn7h4jqb8788ynx61i2j13fq19y-mastodon-gems-4.3.5/lib/ruby/gems/3.3.0' , execute `gem env` for more information
mastodon-init-dirs[911]: To install the version of bundler this project requires, run `gem install bundler -v '~> 2.6'`
```
