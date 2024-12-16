From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update aider
Date: Mon, 16 Dec 2024 13:18:08 +0000
Message-ID: <363275.c2545612957@nixpkgs.nixlore.dev>
In-Reply-To: <363275@nixpkgs.nixlore.dev>
References: <363275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363275#issuecomment-2545612957
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luxus I've updated aider but I've left the litellm version as is so as to not cause problems.
(As far as I know no other package is relying on bleeding edge litellm).
Usually aider updates the dependencies every two version releases or so, so I'm inclined to wait for the next aider update for the next litellm update.
