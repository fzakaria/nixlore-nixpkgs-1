From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pytest-mock
Date: Fri, 29 Dec 2023 22:16:59 +0000
Message-ID: <277591.c1872368111@nixpkgs.nixlore.dev>
In-Reply-To: <277591@nixpkgs.nixlore.dev>
References: <277591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277591#issuecomment-1872368111
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Looks like a fix is merged in https://github.com/pytest-dev/pytest-mock/pull/403/commits/6da5b0506d6378a8dbe5ae314d5134e6868aeabd -- once this is released one could probably unhide the failing test.
