From: "RalleKa" <RalleKa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kardolus-chatgpt-cli: init at 1.8.4
Date: Sun, 22 Jun 2025 17:51:38 +0000
Message-ID: <418977.c2994346813@nixpkgs.nixlore.dev>
In-Reply-To: <418977@nixpkgs.nixlore.dev>
References: <418977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418977#issuecomment-2994346813
X-GitHub-Login: RalleKa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why not build from source?

That is a fair question. Admittedly, building from source seems to be the better option, however, I am rather new to nixos and therefore had hoped to keep things easy for me by just wrapping the prebuilds. I had a look on how complicated it actually is to build from source and rewrote the package to do so instead. Please carefully check the code, though, given my lack of experience.
