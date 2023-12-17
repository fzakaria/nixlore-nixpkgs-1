From: "syedmoizurrehman" <syedmoizurrehman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simple-term-menu: init at 1.6.4
Date: Sun, 17 Dec 2023 11:07:58 +0000
Message-ID: <274960.c1859139885@nixpkgs.nixlore.dev>
In-Reply-To: <274960@nixpkgs.nixlore.dev>
References: <274960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274960#issuecomment-1859139885
X-GitHub-Login: syedmoizurrehman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this change by importing my local nixpkgs and using the `simple-term-menu` package. I don't see any unit tests in the upstream so, I have left `nativeCheckInputs` empty. Please let me know if this needs to be populated.
