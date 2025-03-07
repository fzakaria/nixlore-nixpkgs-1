From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2025-03-03
Date: Fri, 07 Mar 2025 16:04:36 +0000
Message-ID: <386892.c2706839708@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892#issuecomment-2706839708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the brotlicffi removal from requests? I think we want to provide brotli compression support by default. https://github.com/psf/requests/blob/1764cc938efc3cc9720188dfa6c3852c45211aa0/docs/community/faq.rst#encoded-data

Why should we provide it by default if upstream doesn't do so? Providing it also breaks some tests in ibm-cloud-sdk-core and python-picnic-api2.
