From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-plugin-prometheus-sd: init at 1.1.1
Date: Mon, 02 Dec 2024 12:26:54 +0000
Message-ID: <307786.c2511403574@nixpkgs.nixlore.dev>
In-Reply-To: <307786@nixpkgs.nixlore.dev>
References: <307786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307786#issuecomment-2511403574
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something has gone wrong somewhere, I'm somewhat certion that `lib.fakeHash` should not allow the source derivation to build. Unless that derivation has a has of `lib.fakeHash` 😅
