From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Fri, 23 May 2025 06:26:45 +0000
Message-ID: <409327.c2903400617@nixpkgs.nixlore.dev>
In-Reply-To: <409327@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#issuecomment-2903400617
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually think I might try to merge the 2 xargs calls into one and see how that performs
