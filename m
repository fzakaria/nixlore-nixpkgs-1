From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Tue, 29 Apr 2025 12:16:44 +0000
Message-ID: <364692.c2838590699@nixpkgs.nixlore.dev>
In-Reply-To: <364692@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#issuecomment-2838590699
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reviewing the [upstream RPM build script](https://github.com/JoseExposito/touche/blob/2.0.14/rpm/touche.spec#L49), it appears that the executable name is indeed supposed to be `com.github.joseexposito.touche`. Given that this is apparently intentional, I'm going to change `touche` into a symlink so that the original name is still respected
