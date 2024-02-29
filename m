From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: init at 2.10.1
Date: Thu, 29 Feb 2024 07:40:13 +0000
Message-ID: <291647.c1970576588@nixpkgs.nixlore.dev>
In-Reply-To: <291647@nixpkgs.nixlore.dev>
References: <291647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291647#issuecomment-1970576588
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the RFC 169 only for the naming scheme "with_...". I think no CLI tool allows setting these flags. Please change with_tts to true in the Nix expression. But, as defined in the meta set, with_tts is currently broken.

Regarding build type clblas, I update the PR, which allows setting with_clblas.
