From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam unable to upload minidumps
Date: Sat, 10 Feb 2024 13:10:25 +0000
Message-ID: <286349.c1937004360@nixpkgs.nixlore.dev>
In-Reply-To: <286349@nixpkgs.nixlore.dev>
References: <286349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286349#issuecomment-1937004360
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used ``git bisect --first-parent`` to narrow the regression to 03cd3a6324af183a660a67a14675989934ece970 which is the last staging merge, but there's a lot of uncached builds to go through for the specific commit.
