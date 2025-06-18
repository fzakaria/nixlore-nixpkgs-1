From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: fix darwin install
Date: Wed, 18 Jun 2025 10:15:40 +0000
Message-ID: <417795.c2983603451@nixpkgs.nixlore.dev>
In-Reply-To: <417795@nixpkgs.nixlore.dev>
References: <417795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417795#issuecomment-2983603451
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik This is just my guess on how to fix that. I didn't test the actual fix. I went with this way of resolving the problem as 2 separate AIs (Gemini, Claude) had this suggestion in common. It sounds plausible after checking the documentation and exploring CMAKE_INSTALL_RPATH use in the nixpkgs repo.
