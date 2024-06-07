From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmagent: build from victoriametrics derivation
Date: Fri, 07 Jun 2024 18:46:14 +0000
Message-ID: <308271.c2155345976@nixpkgs.nixlore.dev>
In-Reply-To: <308271@nixpkgs.nixlore.dev>
References: <308271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308271#issuecomment-2155345976
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it was included before by accident, we might as well disabled it.

I am actually not sure if its by accident. I personally find it absolute useful as one likely want to scrape the vm server  as well.
But as it seems that others are not in favor of this use case (as now you two seem to be in favor of disabling it) and the freeze is over, i have pushed an update that removes vmagent from the victoriametrics package and added an entry for 24.11 release notes as it might break users setup otherwise.
