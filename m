From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]onnxruntime: 1.21.0 -> 1.22.0
Date: Tue, 01 Jul 2025 14:28:23 +0000
Message-ID: <409347.c3024290647@nixpkgs.nixlore.dev>
In-Reply-To: <409347@nixpkgs.nixlore.dev>
References: <409347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409347#issuecomment-3024290647
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do we think of backporting this to 25.05? immich-machine-learning is crashing on my aarch64-linux machine due to https://github.com/microsoft/onnxruntime/issues/23957 and cherry-picking this myself fixes it. (thanks @mweinelt for pointing me to the issue!)
