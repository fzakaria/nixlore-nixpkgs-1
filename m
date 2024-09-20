From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_4_19: drop
Date: Fri, 20 Sep 2024 15:21:46 +0000
Message-ID: <343283.c2363979593@nixpkgs.nixlore.dev>
In-Reply-To: <343283@nixpkgs.nixlore.dev>
References: <343283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343283#issuecomment-2363979593
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documented here as something to do alongside the feature freeze announcement: https://nixos.github.io/release-wiki/Feature-Freeze-Announcement.html?highlight=kernel#pre-release-cleanupza

> Remove attributes that we know we will not be able to support, especially if there is a stable alternative. E.g. Check that our Linux kernels’ [projected end-of-life](https://www.kernel.org/category/releases.html) are after our release projected end-of-life.

> The feature freeze announcement should be done 8 weeks before the release to inform subsystem maintainers about the upcoming feature freeze

We are already about 8 weeks to release
