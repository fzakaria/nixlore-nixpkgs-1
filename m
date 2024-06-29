From: "DSeeLP" <DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sat, 29 Jun 2024 20:53:56 +0000
Message-ID: <315139.c2198332705@nixpkgs.nixlore.dev>
In-Reply-To: <315139@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#issuecomment-2198332705
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied all suggestions from @Aleksanaa to use `install` instead of `mkdir` and `cp` afterwards and to use the unwrapped of mpv version and to specify the flutter release.
@Guanran928 the flickering also happens to me. It also happens on Ubuntu 24.04 with the release binaries. I reported it https://github.com/jmshrv/finamp/issues/801.
