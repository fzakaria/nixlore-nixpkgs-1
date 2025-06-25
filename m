From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lxml-html-clean: pin libxml2 to 2.13.8
Date: Wed, 25 Jun 2025 13:28:28 +0000
Message-ID: <419870.c3004777424@nixpkgs.nixlore.dev>
In-Reply-To: <419870@nixpkgs.nixlore.dev>
References: <419870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419870#issuecomment-3004777424
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you need to add the hash:
```
error: in pure evaluation mode, 'fetchTarball' requires a 'sha256' argument
```
