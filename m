From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php83.extensions.soap: Re-enable tests
Date: Tue, 27 Aug 2024 09:00:25 +0000
Message-ID: <337665.c2311957758@nixpkgs.nixlore.dev>
In-Reply-To: <337665@nixpkgs.nixlore.dev>
References: <337665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337665#issuecomment-2311957758
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the Darwin fails on 8.4 as well, although not fatally:

```
Bug #49278 (SoapClient::__getLastResponseHeaders returns NULL if wsdl operation !has output) [tests/bugs/bug49278.phpt]
Bug #55639 (Digest authentication dont work) [tests/bugs/bug55639.phpt]
Bug #76232 (SoapClient Cookie Header Semicolon) [tests/bugs/bug76232.phpt]
SOAP customized Content-Type, eg. SwA use case [tests/custom_content_type.phpt]
```

And on 8.1:

```
SOAP customized Content-Type, eg. SwA use case [tests/custom_content_type.phpt]
```
