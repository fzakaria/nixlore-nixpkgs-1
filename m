From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift-5.8
Date: Fri, 12 Jul 2024 15:46:44 +0000
Message-ID: <320900.c2225860889@nixpkgs.nixlore.dev>
In-Reply-To: <320900@nixpkgs.nixlore.dev>
References: <320900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320900#issuecomment-2225860889
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once https://github.com/NixOS/nixpkgs/pull/307880 lands on master (soon), passing hardeningDisable = [ "zerocallusedregs" ]; to the derivation and unmarking it as broken, will solve this issue.

in case nobody else did it yet: #326588
