From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidginPackages: re-add recurseIntoAttrs
Date: Sat, 27 Jul 2024 04:53:50 +0000
Message-ID: <330220.c2253765005@nixpkgs.nixlore.dev>
In-Reply-To: <330220@nixpkgs.nixlore.dev>
References: <330220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330220#issuecomment-2253765005
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm just on my phone right now, but from what I can see, ofborg did succeed in the original PR. The problem here seems to have not been an eval failure, but rather the accidental removal of some Hydra jobs (see PR description)
