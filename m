From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lua-language-server-3.11.1 x86_64-darwin
Date: Wed, 16 Oct 2024 22:52:55 +0000
Message-ID: <347742.c2418101838@nixpkgs.nixlore.dev>
In-Reply-To: <347742@nixpkgs.nixlore.dev>
References: <347742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347742#issuecomment-2418101838
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird Gonna close this, it seems like it was a transient issue on hydra and my replication of the errors were from weirdness with it having an impure dependency and remote building. https://hydra.nixos.org/build/274929146
