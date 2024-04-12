From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 2.0.3
Date: Fri, 12 Apr 2024 07:59:28 +0000
Message-ID: <276539.c2051224051@nixpkgs.nixlore.dev>
In-Reply-To: <276539@nixpkgs.nixlore.dev>
References: <276539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276539#issuecomment-2051224051
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unl0kr 2.0.3 does not pass `nixosTests.systemd-initrd-luks-unl0kr` and I've not had chance to look into why. 2.0.2 does pass though, so it's something about the 2.0.2 -> 2.0.3 change.

Maybe BuffyBox passes?
