From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hedgedoc (when patched in patchPhase)
Date: Fri, 14 Jun 2024 22:21:49 +0000
Message-ID: <319853.c2168835403@nixpkgs.nixlore.dev>
In-Reply-To: <319853@nixpkgs.nixlore.dev>
References: <319853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319853#issuecomment-2168835403
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't deny the patching *might've* done something, although it is unlikely. I could try experimenting a bit with it next week and reporting the results. As for the glibc side effect, it could be a false positive, however in that case, the way in which this package's building breaks is probably beyond my comprehension.
