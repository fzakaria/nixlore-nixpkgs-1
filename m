From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nat: Add hairpin functionality for dmz host
Date: Fri, 16 May 2025 16:17:15 +0000
Message-ID: <315974.c2887159387@nixpkgs.nixlore.dev>
In-Reply-To: <315974@nixpkgs.nixlore.dev>
References: <315974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315974#issuecomment-2887159387
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Thanks to your comment I went searching and probably found an equivalent iptables rule. This is currently _completely untested_ besides the automated nixos nat test. So please test this rule thoroughly :)
