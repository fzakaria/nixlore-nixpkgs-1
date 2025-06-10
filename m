From: "lilith-aster" <lilith-aster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler
Date: Tue, 10 Jun 2025 06:16:01 +0000
Message-ID: <414649.c2957806935@nixpkgs.nixlore.dev>
In-Reply-To: <414649@nixpkgs.nixlore.dev>
References: <414649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414649#issuecomment-2957806935
X-GitHub-Login: lilith-aster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's an tmpfs out of space issue. Sorry, my fault. When tmpfs is filled too much it's make build failed almost immediately so it looks like an config issue.
