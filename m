From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker_27 update (27.0.2 -> 27.0.3) only includes cli hash, not moby package
Date: Tue, 16 Jul 2024 16:56:31 +0000
Message-ID: <327692.c2231398945@nixpkgs.nixlore.dev>
In-Reply-To: <327692@nixpkgs.nixlore.dev>
References: <327692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327692#issuecomment-2231398945
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How was this built?

It's to do with how FODs work in nix and nixpkgs; this would be ultimately looked at in some PRs such as  #294068. But we should also have the update script corrected (r-ryantm is an update bot).
