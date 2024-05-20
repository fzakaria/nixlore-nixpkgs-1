From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Mon, 20 May 2024 12:47:56 +0000
Message-ID: <312900.c2120395466@nixpkgs.nixlore.dev>
In-Reply-To: <312900@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#issuecomment-2120395466
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done considering https://github.com/NixOS/nixpkgs/pull/291442. I opted against reusing the module, I think having a module which in the end adds one udev rule is not worth the extra file in the tree.

 @sund3RRR  Can you check this build on darwin? I see a chance that it might just work.
 @GrahamcOfBorg build imsprog
