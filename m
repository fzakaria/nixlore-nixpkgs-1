From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Thu, 27 Feb 2025 20:16:17 +0000
Message-ID: <385341.c2689020398@nixpkgs.nixlore.dev>
In-Reply-To: <385341@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#issuecomment-2689020398
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we make `headers` mean a different thing, wouldn't it be considered a breaking change.
And if it's a breaking change, I think we wouldn't be allowed to backport it.
But if we don't backport it, we're going to have a situation where stable has a different meaning for `.headers`.

I think the most sensible solution would be to keep it as `headers-extracted` or `headers-unpacked` or `headers-dir`.

Or if you have any other ideas, do tell.
