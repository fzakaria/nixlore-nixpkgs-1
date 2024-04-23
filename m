From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: move LICENSE.txt
Date: Tue, 23 Apr 2024 16:25:21 +0000
Message-ID: <300901.c2072867432@nixpkgs.nixlore.dev>
In-Reply-To: <300901@nixpkgs.nixlore.dev>
References: <300901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300901#issuecomment-2072867432
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy I'm not 100% sure, if I get what you suggest correctly 🤔
Do you mean, hard coding the renaming step for OrcaSlicer?

I would solve it by using `mv $out/LICENSE.txt $out/LICENSE-${finalAttrs.pname}.txt` or similar 🤔
