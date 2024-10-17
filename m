From: "chrisguida" <chrisguida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss-cacert fails to build with extra cert
Date: Thu, 17 Oct 2024 23:57:37 +0000
Message-ID: <309623.c2420887566@nixpkgs.nixlore.dev>
In-Reply-To: <309623@nixpkgs.nixlore.dev>
References: <309623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309623#issuecomment-2420887566
X-GitHub-Login: chrisguida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems this is breaking the new version of nss-cacert:

`security.pki.certificateFiles = [ "/root/cert" ];`

It worked on the old version and is preventing from from updating my system.

What is the new way to install a custom cert?
