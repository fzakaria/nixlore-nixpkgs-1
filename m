From: "qlibp" <qlibp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Tue, 24 Jun 2025 15:19:24 +0000
Message-ID: <409848.c3000933578@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-3000933578
X-GitHub-Login: qlibp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt   All works fine with git

![Image](https://github.com/user-attachments/assets/17401cbc-aaee-45b6-825a-db2f9ae51c09)

---
Btw, `GIT_SSL_CAINFO` I set to test nix-prefetch-git, but not work either. I take a look at nix-prefetch-git's code, seems that it force the ca-cert to use nss-cacert one instead of using user provided one. I don't know if I got that wrong.
