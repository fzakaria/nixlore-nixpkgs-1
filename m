From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `git clone` fails inside dockerTools.buildNixShellImage
Date: Sat, 02 Mar 2024 23:01:56 +0000
Message-ID: <290400.c1974933650@nixpkgs.nixlore.dev>
In-Reply-To: <290400@nixpkgs.nixlore.dev>
References: <290400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290400#issuecomment-1974933650
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ohh good catch. Could you make a PR to also set `NIX_SSL_CERT_FILE` for `buildNixShellImage`?

I guess @dawidd6 was faster^^
