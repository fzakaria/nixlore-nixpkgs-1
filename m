From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: set LimitNOFILE
Date: Fri, 26 Jan 2024 22:44:49 +0000
Message-ID: <283981.r1846686186@nixpkgs.nixlore.dev>
In-Reply-To: <283981@nixpkgs.nixlore.dev>
References: <283981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283981#pullrequestreview-1846686186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've recently ran into the same issue and fixed it by setting NOFile to 1048576 but the number shouldn't really matter.

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
