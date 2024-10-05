From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenSSL-related fixes for staging-next (2024-10-02)
Date: Sat, 05 Oct 2024 09:15:09 +0000
Message-ID: <345998.c2394992087@nixpkgs.nixlore.dev>
In-Reply-To: <345998@nixpkgs.nixlore.dev>
References: <345998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345998#issuecomment-2394992087
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not a more specific version? Honestly I'm surprised that right now `openssl_3` points to `openssl_3_0` and `openssl` points to `openssl_3_3`.
> 
> EDIT: it's how confusingly we've setup the openssl names, I'm afraid.

I nevertheless adapted this and removed openssl_3. As it is not clear if openssl_3 should point to the oldest or newest version of 3.x. openssl_3_0 and openssl_3_3 are more explicit in this now.

@vcunat
