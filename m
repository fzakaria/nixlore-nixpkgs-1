From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: prefix libPath with lib in manifest builder
Date: Tue, 12 Dec 2023 20:46:52 +0000
Message-ID: <273779.c1852787002@nixpkgs.nixlore.dev>
In-Reply-To: <273779@nixpkgs.nixlore.dev>
References: <273779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273779#issuecomment-1852787002
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC it does an eval of the base branch (master in this case), and an eval of the head branch (your branch). Either can fail the eval step
