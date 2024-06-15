From: "vincentberthier" <vincentberthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp
Date: Sat, 15 Jun 2024 15:16:28 +0000
Message-ID: <320073.c2169875808@nixpkgs.nixlore.dev>
In-Reply-To: <320073@nixpkgs.nixlore.dev>
References: <320073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320073#issuecomment-2169875808
X-GitHub-Login: vincentberthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem (with floorp and floorp-unwrapped).
Here’s the error:
![image](https://github.com/NixOS/nixpkgs/assets/34085617/db186bf8-3d96-46e9-a0b1-4e772cf5f01b)

That feature was removed in February, so either update the qcms crate to 0.3 or downgrade the rust compiler version (1.76 could work).
