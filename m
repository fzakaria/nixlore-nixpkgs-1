From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] android-studio-full: init
Date: Sun, 16 Jun 2024 06:57:35 +0000
Message-ID: <320193.r2121130123@nixpkgs.nixlore.dev>
In-Reply-To: <320193@nixpkgs.nixlore.dev>
References: <320193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320193#pullrequestreview-2121130123
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if we need to introduce a breaking change in a stable release. ie. Removal of androidPkgs_9

Note that, changelog update to 24.05 is already merged and is in master. If this backport is rejected, the relevant changelog should be moved to 24.11 instead.
