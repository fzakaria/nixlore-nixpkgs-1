From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ebook2audiobook
Date: Wed, 21 May 2025 21:58:21 +0000
Message-ID: <403227.c2899346860@nixpkgs.nixlore.dev>
In-Reply-To: <403227@nixpkgs.nixlore.dev>
References: <403227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403227#issuecomment-2899346860
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very difficult to package as of now (~25.11), because gensim, a core dependency of ebook2audiobook is marked broken for modern Python interpreters. I suggest running the Docker version for now if that is possible; until gensim gets sorted out it's very unlikely to be natively packaged for Nix (also it pulls in about 10 other modules but I already have written derivations for those)
