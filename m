From: "bmanuel" <bmanuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Fri, 23 Aug 2024 22:05:57 +0000
Message-ID: <334243.c2307867534@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2307867534
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My opinion here would be to just build the DriverKit version. Mac OS 10.15 is almost 5 years old at this point, so supporting the older kext version seems like a lot of work for potentially zero reward. I can make an attempt at that, but I may need some help.
