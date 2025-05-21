From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Wed, 21 May 2025 07:40:09 +0000
Message-ID: <384974.c2896928912@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2896928912
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a source build is definitely preferred for nixpkgs, but it doesn't have to be "one or the other". There is no reason not to move the current package to `radarr-bin` for people that are concerned about upstream compatibility and support (provided someone is willing to maintain it), so we can cover both interests. :)
