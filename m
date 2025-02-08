From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmp: Portability improvements
Date: Sat, 08 Feb 2025 12:34:25 +0000
Message-ID: <380299.c2645367890@nixpkgs.nixlore.dev>
In-Reply-To: <380299@nixpkgs.nixlore.dev>
References: <380299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380299#issuecomment-2645367890
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst there's a merge conflict when I try to reapply this PR on staging because you've added Python as an unconditional build input. Should I keep it unconditional, or make it conditional like in this PR?
