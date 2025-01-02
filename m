From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 02 Jan 2025 01:58:13 +0000
Message-ID: <369777.c2567221959@nixpkgs.nixlore.dev>
In-Reply-To: <369777@nixpkgs.nixlore.dev>
References: <369777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369777#issuecomment-2567221959
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think I was just overriding it wrong and it *is* GCC 14. Hopefully we can find a more elegant solution than simply rolling back the compiler.
