From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iferr: 2018-06-15 -> 0-unstable-2024-01-22
Date: Thu, 28 Mar 2024 00:25:39 +0000
Message-ID: <296170.c2024193843@nixpkgs.nixlore.dev>
In-Reply-To: <296170@nixpkgs.nixlore.dev>
References: <296170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296170#issuecomment-2024193843
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke eval, due to duplicate `meta.mainProgram`.
