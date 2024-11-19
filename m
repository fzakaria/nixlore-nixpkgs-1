From: "Nishimara" <Nishimara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret: extra features
Date: Tue, 19 Nov 2024 16:05:10 +0000
Message-ID: <356339.c2486129607@nixpkgs.nixlore.dev>
In-Reply-To: <356339@nixpkgs.nixlore.dev>
References: <356339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356339#issuecomment-2486129607
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try looking into `ip46tables`. Firewall have this hack to execute commands with both `iptables` and `ip6tables`.
