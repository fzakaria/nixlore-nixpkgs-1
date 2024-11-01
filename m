From: "pdietl" <pdietl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "patchelf: wrong ELF type" messages from audit-tmpdir.sh setup hook when building
Date: Fri, 01 Nov 2024 22:14:21 +0000
Message-ID: <334969.c2452660348@nixpkgs.nixlore.dev>
In-Reply-To: <334969@nixpkgs.nixlore.dev>
References: <334969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334969#issuecomment-2452660348
X-GitHub-Login: pdietl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I go this route, would I make building the tool a derivation somewhere? If so, how should I add it to the stdenv packages? 

And no I didn't discuss with Patchelf maintainers. I think it's reasonable to produce such an error message.
