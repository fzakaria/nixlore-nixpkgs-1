From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss-cacert fails to build with extra cert
Date: Thu, 09 May 2024 14:29:38 +0000
Message-ID: <309623.c2102777362@nixpkgs.nixlore.dev>
In-Reply-To: <309623@nixpkgs.nixlore.dev>
References: <309623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309623#issuecomment-2102777362
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue here. Any file besides `/etc/ssl/certsca-bundle.crt` in `security.pki.certificateFiles` causes this error.
