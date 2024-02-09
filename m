From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ugm: init at 1.4.0
Date: Fri, 09 Feb 2024 11:22:44 +0000
Message-ID: <287467.c1935749689@nixpkgs.nixlore.dev>
In-Reply-To: <287467@nixpkgs.nixlore.dev>
References: <287467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287467#issuecomment-1935749689
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [readme](https://github.com/ariasmn/ugm#notes), this program can't work well on Darwin, although it can be compiled normally. Should I add `badPlatforms = [ platforms.darwin ];` in `meta`?
