From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustPlatform.fetchCargoTarball: deprecate
Date: Mon, 03 Feb 2025 19:24:31 +0000
Message-ID: <378288.c2631877843@nixpkgs.nixlore.dev>
In-Reply-To: <378288@nixpkgs.nixlore.dev>
References: <378288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378288#issuecomment-2631877843
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think the deprecation process will look like?

Perhaps something like this:
- after now until 25.05: have this warning
- after 25.05 until 25.11: make the `useFetchCargoVendor` flag a NOOP with warning and always use `fetchCargoVendor`
- after 25.11: finally remove `useFetchCargoVendor` flag
