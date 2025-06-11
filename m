From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdenlive and octave: add to release-cuda
Date: Wed, 11 Jun 2025 17:56:20 +0000
Message-ID: <414778.c2963701325@nixpkgs.nixlore.dev>
In-Reply-To: <414778@nixpkgs.nixlore.dev>
References: <414778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414778#issuecomment-2963701325
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> octave doesn't support CUDA -- if you're adding it because you want its dependencies cached, please add a comment next to it saying that so it's not removed.

Fwiw a large fraction of the items on the list are added solely because of transitive dependencies already and without any comment
