From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openafsServer: automatic extraction of authentication keys from Kerberos 5 service keytab
Date: Tue, 19 Nov 2024 12:46:42 +0000
Message-ID: <337101.c2485622882@nixpkgs.nixlore.dev>
In-Reply-To: <337101@nixpkgs.nixlore.dev>
References: <337101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337101#issuecomment-2485622882
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have modified the AWK script to exit with an error if it could not find any key for the given principal.
I have also modified the wrapping script to be more sensible to errors (`set -eo pipefail`).
I tested the whole pipeline locally, and it seems to be working as intended.

I also took the liberty of retargeting the release notes for 25.05 instead of 24.11.
