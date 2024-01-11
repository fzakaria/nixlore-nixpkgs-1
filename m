From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Thu, 11 Jan 2024 16:11:19 +0000
Message-ID: <275195.c1887496471@nixpkgs.nixlore.dev>
In-Reply-To: <275195@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#issuecomment-1887496471
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good find. I'll admit that I only targeted `x86_64-linux` during packaging, but the derivation shouldn't be platform-specific in any way, IIRC.
