From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tela-circle-icon-theme: do not get libsForqt5 but breeze-icons
Date: Fri, 27 Oct 2023 16:47:36 +0000
Message-ID: <263769.c1783217190@nixpkgs.nixlore.dev>
In-Reply-To: <263769@nixpkgs.nixlore.dev>
References: <263769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263769#issuecomment-1783217190
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Top-level `breeze-icons` is an alias, I'm not sure if it should be used. And the inherit pattern is also discourage since it breaks our magic (splicing) for cross compilation.
