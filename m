From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 22 Feb 2024 15:25:23 +0000
Message-ID: <280062.c1959683358@nixpkgs.nixlore.dev>
In-Reply-To: <280062@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#issuecomment-1959683358
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am replacing this PR with #290643 which is using better approach of adding grid packages to `proj-data` using `withGridPackages` passthru.
