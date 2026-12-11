From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add withUpki option
Date: Fri, 11 Dec 2026 14:09:29 +0000
Message-ID: <578400.c7623076456@nixpkgs.nixlore.dev>
In-Reply-To: <578400@nixpkgs.nixlore.dev>
References: <578400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578400#issuecomment-7623076456
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> upki depends on openssl, but openssl with upki support depends on upki

I think only [upki-openssl](https://github.com/rustls/upki/tree/main/upki-openssl) depends on `openssl`, and we presumably wouldn't need to package that if OpenSSL is supporting upki directly with the `upki.h` integration point. Does that make sense or am I overlooking something?
