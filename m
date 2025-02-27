From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-atlas-cli: merge previous init pr
Date: Thu, 27 Feb 2025 21:09:35 +0000
Message-ID: <385465.c2689117594@nixpkgs.nixlore.dev>
In-Reply-To: <385465@nixpkgs.nixlore.dev>
References: <385465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385465#issuecomment-2689117594
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! You might be able to use [`buildGoModule`](https://nixos.org/manual/nixpkgs/unstable/#ssec-language-go) and remove some code there. (Sorry, I should've mentioned this before.)
