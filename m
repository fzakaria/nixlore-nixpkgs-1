From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: 3.2.1 -> 3.3.1
Date: Mon, 06 Oct 2025 22:27:44 +0000
Message-ID: <411129.c3374477372@nixpkgs.nixlore.dev>
In-Reply-To: <411129@nixpkgs.nixlore.dev>
References: <411129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411129#issuecomment-3374477372
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need this because pamixer fails to compile due to it needing icu-cu which is a typo, it's supposed to be icu-uc.
