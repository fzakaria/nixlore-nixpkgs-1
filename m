From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-23.05] nss_latest: 3.95 -> 3.96
Date: Sat, 16 Dec 2023 20:06:47 +0000
Message-ID: <274728.c1858920300@nixpkgs.nixlore.dev>
In-Reply-To: <274728@nixpkgs.nixlore.dev>
References: <274728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274728#issuecomment-1858920300
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We backport nss_latest releases, since they're required for the latest firefox builds.

The release notes weren't up, but I tested a firefox build on master. Their release management is a bit messy here and there :/
