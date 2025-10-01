From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: replace tls cert/key options and allow removing settings from rendered main.cf
Date: Wed, 01 Oct 2025 15:48:41 +0000
Message-ID: <413427.c3357047684@nixpkgs.nixlore.dev>
In-Reply-To: <413427@nixpkgs.nixlore.dev>
References: <413427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413427#issuecomment-3357047684
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually stumbled over a mail server that was failing the TLS handshake precisely because my postfix was offering a client certificate. The mail server used stalwart as software.

Noting this here before people want to change the default back.
