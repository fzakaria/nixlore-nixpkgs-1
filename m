From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: adds maintainer, adds automatic updating
Date: Thu, 05 Sep 2024 06:01:37 +0000
Message-ID: <338768.c2330668720@nixpkgs.nixlore.dev>
In-Reply-To: <338768@nixpkgs.nixlore.dev>
References: <338768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338768#issuecomment-2330668720
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the changes. I noticed we already have passthru assigned, so maybe it would be worth while putting the update script there rather than having separate passthru entry? Or is there a reason why you went this way?
