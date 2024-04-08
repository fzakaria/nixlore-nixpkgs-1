From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pybibget: init at 0.1.0
Date: Mon, 08 Apr 2024 14:21:42 +0000
Message-ID: <300039.c2042887930@nixpkgs.nixlore.dev>
In-Reply-To: <300039@nixpkgs.nixlore.dev>
References: <300039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300039#issuecomment-2042887930
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait, is this a CLI or a library? if it's solely the former, it should go in `pkgs/by-name` and use [`buildPythonApplication`](https://nixos.org/manual/nixpkgs/unstable/#buildpythonapplication-function)
