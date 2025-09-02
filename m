From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Tue, 02 Sep 2025 09:15:40 +0000
Message-ID: <364167.r3175618558@nixpkgs.nixlore.dev>
In-Reply-To: <364167@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#pullrequestreview-3175618558
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like this approach. It doesn't seem to trigger a mass-rebuild (openssl seems to be cached from what I can tell) so should be fine to merge to master

Reviewed-by: ulrikstrid <ulrikstrid@users.noreply.github.com>
