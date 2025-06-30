From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: clang++ is not able to compile a simple test program.
Date: Mon, 30 Jun 2025 13:00:59 +0000
Message-ID: <421223.c3019066237@nixpkgs.nixlore.dev>
In-Reply-To: <421223@nixpkgs.nixlore.dev>
References: <421223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421223#issuecomment-3019066237
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way to make it default to gcc/g++ as it can compile code on my system unlike clang/clang++ ?

No, Flutter is designed to specifically call clang only and we will not patch that behavior out.
