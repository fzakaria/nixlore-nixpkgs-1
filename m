From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: fix build failure
Date: Sat, 29 Jun 2024 19:58:09 +0000
Message-ID: <323389.c2198322222@nixpkgs.nixlore.dev>
In-Reply-To: <323389@nixpkgs.nixlore.dev>
References: <323389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323389#issuecomment-2198322222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how. We probably need to patch the vendor directory which sounds like more trouble than it is worth. It will probably be fixed with the next mindustry update and then we can unpin or at least update some dependencies.
