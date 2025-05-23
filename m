From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Fri, 23 May 2025 07:23:48 +0000
Message-ID: <409327.c2903518953@nixpkgs.nixlore.dev>
In-Reply-To: <409327@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#issuecomment-2903518953
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually think I might try to merge the 2 xargs calls into one and see how that performs

Nevermind. That would not be a optimal as we would then run an additional process even for files which don't need to be checked. I think this is ready for merge
