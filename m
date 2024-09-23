From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password unable to build
Date: Mon, 23 Sep 2024 18:21:56 +0000
Message-ID: <341801.c2369041630@nixpkgs.nixlore.dev>
In-Reply-To: <341801@nixpkgs.nixlore.dev>
References: <341801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341801#issuecomment-2369041630
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What your two host os revisions show is that they're both based on the same nixpkgs revision (`9357f4f`), which is also the one I tested. Therefore I conclude there is very likely something in your configuration on the broken side which is breaking the package.

I'm afraid I don't know the answer to your question of what would cause it to become undefined.
