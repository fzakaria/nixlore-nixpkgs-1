From: "fangpenlin" <fangpenlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update beanhub-cli and its deps
Date: Fri, 28 Jun 2024 17:58:10 +0000
Message-ID: <321866.c2197402475@nixpkgs.nixlore.dev>
In-Reply-To: <321866@nixpkgs.nixlore.dev>
References: <321866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321866#issuecomment-2197402475
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie indeed it was a flaky test, the result may returned in random order. I have already addressed that with a new version of import:

https://github.com/LaunchPlatform/beanhub-import/compare/0.3.1...0.3.2

now the test should always passes
