From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: (77) error setting certificate file
Date: Sat, 26 Oct 2024 10:32:43 +0000
Message-ID: <351312.c2439483167@nixpkgs.nixlore.dev>
In-Reply-To: <351312@nixpkgs.nixlore.dev>
References: <351312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351312#issuecomment-2439483167
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I'm a bit surprised, `NIX_SSL_CERT_FILE` is also used by `fetchgit` which is widely used, I would have expected this sort of issues to have been spotted already :thinking: 

For the macOS issue, what's the output of `ls -la /etc/ssl/certs/ca-certificates.crt`, it might be similar to https://discourse.nixos.org/t/ssl-ca-cert-error-on-macos/31171/5

> I am on NixOS 24.04 x86_64-linux

Does `/nix/store/pd56ggd50sxnaggw5c533na2w10sncg3-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt` exists and is not empty?
