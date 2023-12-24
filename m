From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.11.2 -> 0.12.0
Date: Sun, 24 Dec 2023 21:49:43 +0000
Message-ID: <276454.c1868599204@nixpkgs.nixlore.dev>
In-Reply-To: <276454@nixpkgs.nixlore.dev>
References: <276454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276454#issuecomment-1868599204
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case it's complaining specifically about `SkCanvas::drawShadow` though, which was added recently and first used in this update. It didn't introduce any new deps afaik. Hmm.
