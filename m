From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK32: fix console crash
Date: Fri, 24 Nov 2023 14:06:53 +0000
Message-ID: <269587.c1825725678@nixpkgs.nixlore.dev>
In-Reply-To: <269587@nixpkgs.nixlore.dev>
References: <269587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269587#issuecomment-1825725678
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is anything in nixpkgs affected by this issue?

Yes, building is not the issue, but e.g. running `veracrypt --text` breaks.
