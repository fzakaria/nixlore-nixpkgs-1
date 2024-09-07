From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytr: 0.2.2 -> 0.2.4
Date: Sat, 07 Sep 2024 23:41:05 +0000
Message-ID: <340371.c2336482624@nixpkgs.nixlore.dev>
In-Reply-To: <340371@nixpkgs.nixlore.dev>
References: <340371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340371#issuecomment-2336482624
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it should work with zoneinfo which replaces pytz, but for some reason that does not work for me on pytr in nixos and there is explicit compat code in Babel for using zoneinfo instead of pytz, but zoneinfo just crashes on looking for TZPATH.
I thought unbreaking it on the first might  be a good idea, before investigation what's actually going wrong (as zoneinfo alone seems to work fine)
