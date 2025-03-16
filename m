From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starc: 0.7.5 -> 0.7.7
Date: Sun, 16 Mar 2025 20:43:34 +0000
Message-ID: <388701.c2727637918@nixpkgs.nixlore.dev>
In-Reply-To: <388701@nixpkgs.nixlore.dev>
References: <388701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388701#issuecomment-2727637918
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not even sure how this PR got made before that landed.

Many packages are detected through other channels by r-ryantm and don't need an explicit update script. Since this seems to work already for `starc`, I'd say you don't need to add the script.
