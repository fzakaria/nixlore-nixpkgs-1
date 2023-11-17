From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] papirus-icon-theme: 20230901 -> 20231101
Date: Fri, 17 Nov 2023 14:35:25 +0000
Message-ID: <264845.c1816540769@nixpkgs.nixlore.dev>
In-Reply-To: <264845@nixpkgs.nixlore.dev>
References: <264845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264845#issuecomment-1816540769
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe following the upstream recommendation to create a package excluding Pantheon-specific icons is worthwhile. The 70MB saved on disk space seems rather significant. Splitting the icons into two packages, utilizing an optinal argument as you explained, appears to be a viable and likely easier-to-maintain solution for nixpkgs.
