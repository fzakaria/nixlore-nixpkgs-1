From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdenlive and octave: add to release-cuda
Date: Mon, 09 Jun 2025 21:55:13 +0000
Message-ID: <414778.c2957125206@nixpkgs.nixlore.dev>
In-Reply-To: <414778@nixpkgs.nixlore.dev>
References: <414778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414778#issuecomment-2957125206
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kdenlive` isn't a top-level attribute so you can't add it there.

`octave` doesn't support CUDA -- if you're adding it because you want its dependencies cached, please add a comment next to it saying that so it's not removed.
