From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Thu, 03 Oct 2024 21:02:43 +0000
Message-ID: <344875.c2392331372@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2392331372
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the `jbigkit` commits and created an override in `aws-workspaces`. Once https://github.com/NixOS/nixpkgs/pull/345659 has landed, we can remove it.

Feel free to clean the `buildInputs`, and tomorrow I'll merge this is everything is OK.
