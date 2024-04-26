From: "Rafostar" <Rafostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Fri, 26 Apr 2024 10:55:13 +0000
Message-ID: <306548.c2079157336@nixpkgs.nixlore.dev>
In-Reply-To: <306548@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#issuecomment-2079157336
X-GitHub-Login: Rafostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for updating this! Just two things if I may:

1. Commit title: `0.5.2 -> 0.5.0` - is this a downgrade? :upside_down_face: 
2. Latest version of Clapper no longer uses `GJS`, please consider removing it from dependencies and app description (OpenGL rendering part can also be removed/updated actually).
