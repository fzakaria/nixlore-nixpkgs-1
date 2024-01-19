From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: fix broken aarch64 build due to missing plugin test
Date: Fri, 19 Jan 2024 12:23:41 +0000
Message-ID: <277032.c1900322870@nixpkgs.nixlore.dev>
In-Reply-To: <277032@nixpkgs.nixlore.dev>
References: <277032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277032#issuecomment-1900322870
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for this taking so long...

Regarding my proposal for changing `pluginOverrides` API, I reached the conclusion after reading more thoroughly the beets' expression, that the current design is not so bad, but the unstable flavor needs maintenance that may be conditioned on the version. Some fixes for the unstable version are available in https://github.com/NixOS/nixpkgs/pull/282042 .
