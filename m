From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: add python3 for routel script
Date: Thu, 02 Oct 2025 08:51:02 +0000
Message-ID: <424834.c3359946151@nixpkgs.nixlore.dev>
In-Reply-To: <424834@nixpkgs.nixlore.dev>
References: <424834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424834#issuecomment-3359946151
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it really worth pulling in python as a dependency for a script that does nothing but output formatting?
This is an issue for interpreter-less systems. 
Maybe we can put it in a separate output, or revert and let people provide python via path environment?
