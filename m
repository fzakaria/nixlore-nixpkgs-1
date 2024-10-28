From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Mon, 28 Oct 2024 14:28:55 +0000
Message-ID: <345140.c2441750674@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#issuecomment-2441750674
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, that's done. The hydra error ("Could not convert list to string" in the `unpackPhase`) is odd to me since we're not getting it during a local build, but I'll see if I can figure that one out. Then we should be good to go.
