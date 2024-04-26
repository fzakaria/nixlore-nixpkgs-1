From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Fri, 26 Apr 2024 11:26:26 +0000
Message-ID: <306548.c2079201218@nixpkgs.nixlore.dev>
In-Reply-To: <306548@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#issuecomment-2079201218
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for updating this! Just two things if I may:
> 
>     1. Commit title: `0.5.2 -> 0.5.0` - is this a downgrade? 🙃
> 
>     2. Latest version of Clapper no longer uses `GJS`, please consider removing it from dependencies and app description (OpenGL rendering part can also be removed/updated actually).

Hi, thanks for the catch on these two.

I've amended the commit title to be correct after the version typo and have removed gjs from the derivation's attribute set, buildInputs and the long description.
