From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 15:41:30 +0000
Message-ID: <272380.c1858081361@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858081361
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The deps fetcher simply uses fetchurl and merges it using runCommand. It doesn't use mitm-cache in any way. mitm-cache is only used for generating deps.json, and for feeding the fetched deps to Gradle.

Oh, that's great! Then I thought those warnings are also from fetchurl.
