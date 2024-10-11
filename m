From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Fri, 11 Oct 2024 08:08:36 +0000
Message-ID: <334557.c2406839531@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2406839531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deployed and then changed the config and then applied the change from this PR which fixed my problem because it was no longer stuck in activating.

@gdamjan I think we are just working around the simplest solution here. The unit shouldn't do all it's work in activating but at most it's start up.
