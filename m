From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: unityhub
Date: Fri, 20 Jun 2025 15:58:58 +0000
Message-ID: <418451.c2992136763@nixpkgs.nixlore.dev>
In-Reply-To: <418451@nixpkgs.nixlore.dev>
References: <418451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418451#issuecomment-2992136763
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure is unrelated to that, seems to be #413845 causing it.

We should probably drop gconf from our dependencies, #39976. Don't know if this breaks 2019 support, but if it does, we'll just have to drop 2019 support.
