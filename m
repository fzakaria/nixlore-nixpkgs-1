From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 2023-09-14 -> unstable-2023-12-31
Date: Fri, 29 Mar 2024 06:53:46 +0000
Message-ID: <273694.c2026770528@nixpkgs.nixlore.dev>
In-Reply-To: <273694@nixpkgs.nixlore.dev>
References: <273694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273694#issuecomment-2026770528
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2e8634c version of home-manager that we switched to in this PR does indeed report its version as "23.11-pre":

https://github.com/nix-community/home-manager/blob/2e8634c252890cb38c60ab996af04926537cbc27/home-manager/home-manager#L1041

Don't ask me why! The json file I linked to has the actual 24.05 version displayed in the warning message. Do you not get that warning?

EDIT: looks like the PR mentioned above might fix it?
