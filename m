From: "jobs62" <jobs62@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss-cacert fails to build with extra cert
Date: Wed, 12 Jun 2024 10:45:56 +0000
Message-ID: <309623.c2162692040@nixpkgs.nixlore.dev>
In-Reply-To: <309623@nixpkgs.nixlore.dev>
References: <309623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309623#issuecomment-2162692040
X-GitHub-Login: jobs62
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been able to build my bundle by using nix-prefetch-url to copy the extra certificat into the store and then use the store path in extraCertificateFiles
