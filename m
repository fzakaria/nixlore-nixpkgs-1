From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pushup: init at 0.2
Date: Sat, 23 Dec 2023 04:50:05 +0000
Message-ID: <276158.c1868205294@nixpkgs.nixlore.dev>
In-Reply-To: <276158@nixpkgs.nixlore.dev>
References: <276158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276158#issuecomment-1868205294
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll have to rebase on master so ofborg can find your maintainer object that we just added.
Also please squash the commits so we just have `pushup: init at 0.2`, we do this because nixpkgs tries to have a atomic git commit history.
