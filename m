From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] espanso: adding packages from espanso/hub as plugins
Date: Mon, 05 May 2025 09:04:06 +0000
Message-ID: <403156.c2850357456@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156#issuecomment-2850357456
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the recent force-push, I took the time to manually go through all the plugins and add `buildInputs` and `meta.platforms` based on the README. However, I did not test if the packages work.
