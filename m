From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: use `g_strcasecmp` instead of `strcasecmp`
Date: Thu, 30 Jan 2025 11:54:21 +0000
Message-ID: <375584.c2624286420@nixpkgs.nixlore.dev>
In-Reply-To: <375584@nixpkgs.nixlore.dev>
References: <375584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375584#issuecomment-2624286420
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, if the package is really dependent on glibc, we also need to add an appropriate broken condition.
