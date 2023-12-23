From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustream-ssl-wolfssl: add missing openssl dependency
Date: Sat, 23 Dec 2023 18:01:14 +0000
Message-ID: <276145.c1868342087@nixpkgs.nixlore.dev>
In-Reply-To: <276145@nixpkgs.nixlore.dev>
References: <276145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276145#issuecomment-1868342087
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mfrischknecht Another idea is making ssl_implementation a list and then using (head ssl_implementation).pname instead of ssl_implementation.pname and buildInputs = ssl_implementation

This would make it easily expandable. But I'm not sure if it fits the style of nixpkgs.
