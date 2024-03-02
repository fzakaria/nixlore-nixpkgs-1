From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: move crt-static default override to wrapper
Date: Sat, 02 Mar 2024 10:49:09 +0000
Message-ID: <291829.c1974761665@nixpkgs.nixlore.dev>
In-Reply-To: <291829@nixpkgs.nixlore.dev>
References: <291829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291829#issuecomment-1974761665
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ugh, this broke doctests, because rustdoc doesn't run rustc through the wrapper
