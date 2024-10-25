From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.38 -> 4.41
Date: Fri, 25 Oct 2024 20:06:17 +0000
Message-ID: <343981.c2438702669@nixpkgs.nixlore.dev>
In-Reply-To: <343981@nixpkgs.nixlore.dev>
References: <343981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343981#issuecomment-2438702669
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you also get rid of the `with lib;` in the `meta` attr please ?

I think you forgot this.
Also, in `src`, use `rev = "refs/tags/${version}";` to prevent branch/tag mismatch.
