From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/configuration-common: explicitly list amazonka packages
Date: Fri, 11 Jul 2025 10:06:54 +0000
Message-ID: <422478.c3061625755@nixpkgs.nixlore.dev>
In-Reply-To: <422478@nixpkgs.nixlore.dev>
References: <422478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422478#issuecomment-3061625755
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't make my mind up about this one, I don't know whether I like it or not. These overrides are temporary only, in principle - they'd go away once there is a new amazonka release. Also, it's unlikely that the list needs to be adjusted before that happens, I think. So maintenance effort is likely still low. But carrying this huge list around in that file? Idk.
