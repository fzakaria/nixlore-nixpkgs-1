From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build with dockerTools fails in GitHubRunnern
Date: Sat, 14 Jun 2025 12:47:42 +0000
Message-ID: <416467.c2972741528@nixpkgs.nixlore.dev>
In-Reply-To: <416467@nixpkgs.nixlore.dev>
References: <416467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416467#issuecomment-2972741528
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around the issue by overriding `dockerTools.fakeNss` instead of using `runAsRoot` to create the needed user and groups.
