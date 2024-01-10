From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: `systemd.network.networks.<name>.DHCP` must be yes/no
Date: Wed, 10 Jan 2024 15:37:32 +0000
Message-ID: <276182.c1885093342@nixpkgs.nixlore.dev>
In-Reply-To: <276182@nixpkgs.nixlore.dev>
References: <276182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276182#issuecomment-1885093342
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible alternatives:
* Use `enum` type to reject bad values at eval time
* Make it accept only bool `true/false`.
