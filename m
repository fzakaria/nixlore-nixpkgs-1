From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] {cc,bintools}-wrapper: Prevent `NIX_HARDENING_ENABLE` clobbers
Date: Tue, 12 Nov 2024 21:03:40 +0000
Message-ID: <354622.c2471577759@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622#issuecomment-2471577759
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle That would be a good idea, but that should come separately. In the meantime it will just affect the host platform, which is fine. (And all of them during native compilation.)
