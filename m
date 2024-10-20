From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sun, 20 Oct 2024 14:51:38 +0000
Message-ID: <332296.c2425025791@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-2425025791
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a few changes:
- Bumped the package to its latest commit
- Added the packaged otbr-firewall script (with patches) in order to setup ip6tables rules referencing the otbr ipset
- Added the included otbr-web service which provides a web interface
- Cleaned up some of the cmake options which were already set by default 
- Split the changelog entry in its own commit
- Rebased over master
