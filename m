From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/parsedmarc: Fix build and runtime
Date: Sun, 14 Jan 2024 16:06:55 +0000
Message-ID: <280940.c1890992933@nixpkgs.nixlore.dev>
In-Reply-To: <280940@nixpkgs.nixlore.dev>
References: <280940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280940#issuecomment-1890992933
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are the package changes also required for release-23.11? If not, could we only backport the module fixes, since they cause no rebuild?
