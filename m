From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix loading of project-specific .Rprofile
Date: Sat, 15 Feb 2025 20:14:32 +0000
Message-ID: <382071.c2661085393@nixpkgs.nixlore.dev>
In-Reply-To: <382071@nixpkgs.nixlore.dev>
References: <382071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382071#issuecomment-2661085393
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, with rstudioServerWrapper, I always got the user .Rprofile, and never the local one.

what do you mean by "local" one? the project specific one? I'm not sure I understand if the suggested fix in this PR breaks the R server wrapper?
