From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwalarmd: init at 0.1.0
Date: Thu, 30 May 2024 20:02:12 +0000
Message-ID: <315703.c2140778237@nixpkgs.nixlore.dev>
In-Reply-To: <315703@nixpkgs.nixlore.dev>
References: <315703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315703#issuecomment-2140778237
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, after reading more about https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes I think `meta.mainProgram` should be also present since it doesn't include `pwalarmctl`.

Tested basic config provided by GitHub repo and worked just fine.
