From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Tue, 18 Mar 2025 16:49:33 +0000
Message-ID: <384323.c2733999175@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2733999175
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, wait. That won't work because we're now passing `finalAttrs.version` into `fetchFromGitHub`. It may appear like it works, but only because the FOD is cached for us.

(I do want to propose a patch, but I'm trying to work out what changes to this will make the update script still happy.)
