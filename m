From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairosvg: fetchPypi -> fetchFromGithub, console-scripts -> console_scripts
Date: Fri, 23 May 2025 16:52:01 +0000
Message-ID: <410225.c2905109610@nixpkgs.nixlore.dev>
In-Reply-To: <410225@nixpkgs.nixlore.dev>
References: <410225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410225#issuecomment-2905109610
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fabaff, sorry to ping you directly but not sure where to turn (seen you working with a lot of python packages lately). How do we determine whether we need to rebuild all dependent packages? Is this because I have changed the upstream to Github? I guess there are multiple ways we can solve this:
- Merge this to staging
- Update version to 2.8.2 as well and merge to staging
- Only add the console-scripts -> console_scripts patch - will this also require a full rebuild?
