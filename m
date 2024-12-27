From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages: doc containers still not appearing in binary cache
Date: Fri, 27 Dec 2024 12:29:57 +0000
Message-ID: <367072.c2563656870@nixpkgs.nixlore.dev>
In-Reply-To: <367072@nixpkgs.nixlore.dev>
References: <367072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367072#issuecomment-2563656870
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems potentially related? The idea is that the full combined packages contain all of these things so Hydra will end up building them even if they don’t have separate jobs (which are a technical bottleneck). Are these packages not contained in the combined packages? I think @vcunat may understand this setup better than me.
