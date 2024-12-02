From: "da-am" <da-am@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nice-dcv-client fails
Date: Mon, 02 Dec 2024 19:12:53 +0000
Message-ID: <361129.c2512515984@nixpkgs.nixlore.dev>
In-Reply-To: <361129@nixpkgs.nixlore.dev>
References: <361129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361129#issuecomment-2512515984
X-GitHub-Login: da-am
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've replaced openssl with openssl_1_1 and that fixes my openssl error but the libcrypto still remains. Should the package be using libxcrypt instead?
I don't know much about nix packaging so how would I ln -s openssl_1_1's libcrypt.so during the installation?
