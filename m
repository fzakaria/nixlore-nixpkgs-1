From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: add clapper-enhancers
Date: Sun, 13 Apr 2025 11:09:41 +0000
Message-ID: <398226.r2762736441@nixpkgs.nixlore.dev>
In-Reply-To: <398226@nixpkgs.nixlore.dev>
References: <398226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398226#pullrequestreview-2762736441
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer clapper-unwrapped (exposed) -> clapper-enhancers (exposed) -> clapper (exposed). As clapper is also used as a library, this makes more sense.
