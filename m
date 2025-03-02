From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 19:22:37 +0000
Message-ID: <385636.c2692868084@nixpkgs.nixlore.dev>
In-Reply-To: <385636@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#issuecomment-2692868084
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, don't stuff everything into nativeBuildInputs, this is not how nixpkgs works.

@NickCao  There's no need for hostility, I will push a fix asap.
Re repositories, I still think my approach would work better and I don't see that as a maintenance hassle (?) - I do not see an advantage in pulling in the whole of `boost` (gigabytes?) and then not using it?

@GaetanLepage thoughts?
