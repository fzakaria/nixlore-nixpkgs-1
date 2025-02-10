From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Mon, 10 Feb 2025 12:21:57 +0000
Message-ID: <377439.c2647831251@nixpkgs.nixlore.dev>
In-Reply-To: <377439@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#issuecomment-2647831251
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: should some of the package descriptions be improved?

![image](https://github.com/user-attachments/assets/7a1fe0ca-f9e5-4784-b9dd-3f1eecaa9766)

It seems like the Rocq Prover description could mention that it is the new name of the Coq proof assistant. Perhaps, having the `coq_9_0` package mention that it is the Rocq Prover with compatibility wrappers would be nice as well, but I have no idea if this is easy to change only for `coq` >= 9. And indeed, we can see that for `coqPackages.stdlib`, the description is problematic (Compatibility metapackage for Coq Stdlib library after the Rocq renaming) given that it is at version 8.20. BTW, should this package exist at all in the `coqPackages_8_20` package set?

I find it interesting BTW that `coq_9_0` was listed when I searched for `rocq`. No idea why, but that's cool!
