From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard interface added for client results in build failure `line 2: .service: command not found`
Date: Thu, 18 Apr 2024 18:14:10 +0000
Message-ID: <305111.c2064813128@nixpkgs.nixlore.dev>
In-Reply-To: <305111@nixpkgs.nixlore.dev>
References: <305111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305111#issuecomment-2064813128
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This occurs if the `publicKey` has a newline at the end of it which my file did.
