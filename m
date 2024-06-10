From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GJS programs need to be wrapped specially
Date: Mon, 10 Jun 2024 15:11:51 +0000
Message-ID: <318830.c2158625873@nixpkgs.nixlore.dev>
In-Reply-To: <318830@nixpkgs.nixlore.dev>
References: <318830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318830#issuecomment-2158625873
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the wrapper hook would use `wrapProgram`. as a workaround for now, have you tried with `dontWrapGApps = true;` + `makeBinaryWrapper` instead?

(EDIT: had it backwards)
