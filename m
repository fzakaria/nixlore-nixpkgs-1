From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: Allow characters like before
Date: Tue, 13 Aug 2024 21:33:17 +0000
Message-ID: <334473.c2287175835@nixpkgs.nixlore.dev>
In-Reply-To: <334473@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473#issuecomment-2287175835
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so I meant, should we not have an assertion in nixos then that fails if a specialisation name has a `+`, just to avoid anyone ending up in such a situation?
