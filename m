From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Mon, 06 Jan 2025 11:45:49 +0000
Message-ID: <364167.c2572945141@nixpkgs.nixlore.dev>
In-Reply-To: <364167@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#issuecomment-2572945141
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably have time again to look at this starting next week. Is there any upcoming user of this in nixpkgs? Are there any other OpenSSL providers besides TPM 2.0, esdm and oqs we can build/test this with?

I'm also not really happy with introducing a default package for every provider combination. Nevertheless, using providers should be made easier :+1:.
