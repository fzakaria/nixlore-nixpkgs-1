From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "patchelf: wrong ELF type" messages from audit-tmpdir.sh setup hook when building
Date: Sat, 09 Nov 2024 09:19:55 +0000
Message-ID: <334969.c2466141934@nixpkgs.nixlore.dev>
In-Reply-To: <334969@nixpkgs.nixlore.dev>
References: <334969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334969#issuecomment-2466141934
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I go this route, would I make building the tool a derivation somewhere?

Yes.

> If so, how should I add it to the stdenv packages?

I don't know, but there are probably some examples of this very thing in nixpkgs.

> And no I didn't discuss with Patchelf maintainers. I think it's reasonable to produce such an error message.

Ok.

I'm sorry to not be of more help. Perhaps you can post on discourse to get more eyes on this topic? Or look into who did relevant changes to stdenv previously and ping them?
