From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsv: enable all features, qsvlite: init
Date: Fri, 16 May 2025 13:45:21 +0000
Message-ID: <407590.c2886773938@nixpkgs.nixlore.dev>
In-Reply-To: <407590@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590#issuecomment-2886773938
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might make sense to gate this feature behind an override option / feature gate

I disagree, this will force everyone who need sqlp (the main feature of qsv IMO) to build qsv from source. Compile times are not an issue for hydra.
