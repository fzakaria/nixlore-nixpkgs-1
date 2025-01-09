From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jesec-rtorrent: 0.9.8-r16 -> 0.9.8-r16-unstable-2023-07-21
Date: Thu, 09 Jan 2025 23:10:33 +0000
Message-ID: <371676.r2541127224@nixpkgs.nixlore.dev>
In-Reply-To: <371676@nixpkgs.nixlore.dev>
References: <371676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371676#pullrequestreview-2541127224
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Maybe* we should just apply https://github.com/jesec/libtorrent/commit/ed30d713e06dbe14edffd3afdf465d67ad69174f instead? Not 100% thrilled about shipping a (technically) bleeding-edge build of this for swarm etiquette reasons, especially since this is still a fork.

Open to hearing your thoughts if you actively use the software (though it's OK if you're just interested in fixing it because of the issue!)
