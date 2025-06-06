From: "aroffringa" <aroffringa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glight: init at 0.9.2
Date: Fri, 06 Jun 2025 09:24:57 +0000
Message-ID: <410800.c2948639703@nixpkgs.nixlore.dev>
In-Reply-To: <410800@nixpkgs.nixlore.dev>
References: <410800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410800#issuecomment-2948639703
X-GitHub-Login: aroffringa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so ola installation seems to address indeed the first point. Hmm the exception seems to occur inside ola, so not quite inside of the glight code, which makes it a bit harder for me to address. I don't get this exception with the ola version that is in Debian, and I used to compile ola myself from the master branch and that also worked at that point (but is some time back). My first though would be that there is some incompatibility inside ola and the dependencies of ola, like the google proto buffer lib...
