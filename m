From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlir: marked as broken but build succeeds
Date: Mon, 05 May 2025 04:00:16 +0000
Message-ID: <402482.c2849851480@nixpkgs.nixlore.dev>
In-Reply-To: <402482@nixpkgs.nixlore.dev>
References: <402482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402482#issuecomment-2849851480
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for letting me know. Originally, MLIR was marked as broken when we bumped to 20.1.1 (context: https://github.com/NixOS/nixpkgs/pull/387155#issuecomment-2735307617). I'll update #402959 and unmark MLIR as broken since I gave it a try as well and it works.
