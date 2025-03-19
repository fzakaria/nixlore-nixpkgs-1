From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] mastodon: 4.3.4 -> 4.3.6
Date: Wed, 19 Mar 2025 06:45:21 +0000
Message-ID: <389693.c2735514989@nixpkgs.nixlore.dev>
In-Reply-To: <389693@nixpkgs.nixlore.dev>
References: <389693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389693#issuecomment-2735514989
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error start service:
```
server # [   11.535439] mastodon-init-dirs[852]: Activating bundler (~> 2.6) failed:
server # [   11.538519] mastodon-init-dirs[852]: Could not find 'bundler' (~> 2.6) - did find: [bundler-2.5.22,bundler-2.5.22]
server # [   11.542703] mastodon-init-dirs[852]: Checked in 'GEM_PATH=/nix/store/hc83jki01n3xnnzi6bw0xgnxca6q6d28-mastodon-gems-4.3.6/lib/ruby/gems/3.3.0' , execute `gem env` for more information
server # [   11.546800] mastodon-init-dirs[852]: To install the version of bundler this project requires, run `gem install bundler -v '~> 2.6'`
```
