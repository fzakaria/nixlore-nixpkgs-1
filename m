From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: Set meta.mainProgram
Date: Fri, 08 Dec 2023 19:45:38 +0000
Message-ID: <272976.c1847756661@nixpkgs.nixlore.dev>
In-Reply-To: <272976@nixpkgs.nixlore.dev>
References: <272976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272976#issuecomment-1847756661
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi, `meta` attributes don't influence the derivation, so nothing can break if just `meta` is changed :)
