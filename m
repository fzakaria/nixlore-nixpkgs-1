From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Fri, 14 Mar 2025 18:14:34 +0000
Message-ID: <383499.c2725432304@nixpkgs.nixlore.dev>
In-Reply-To: <383499@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#issuecomment-2725432304
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @caffineehacker , as far as I can tell they're both required. It might be working before if the cert.pem was put there manually by running cloudflared login, but I guess I can make a separate PR removing the assertion.
