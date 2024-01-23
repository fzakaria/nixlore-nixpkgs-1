From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 1.2.1 -> 2.1.0
Date: Tue, 23 Jan 2024 17:51:48 +0000
Message-ID: <283008.c1906608566@nixpkgs.nixlore.dev>
In-Reply-To: <283008@nixpkgs.nixlore.dev>
References: <283008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283008#issuecomment-1906608566
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can improve how spin interacts with the cloud plugin, but I believe that can be improved on a later PR.

For now, I just patched the interpreter on the `cloud` binary that spin downloaded and that seems to have worked just fine. I think it would be great if we can provide the cloud binary ourselves, and let spin use that instead of it trying to download it.

Something to look into :)
