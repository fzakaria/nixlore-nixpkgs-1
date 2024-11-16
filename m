From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: backport netrc regression fix
Date: Sat, 16 Nov 2024 04:15:58 +0000
Message-ID: <356133.r2440293557@nixpkgs.nixlore.dev>
In-Reply-To: <356133@nixpkgs.nixlore.dev>
References: <356133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356133#pullrequestreview-2440293557
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd target staging-next for this PR. 

curl and git are critical packages that we don't want broken in master.
