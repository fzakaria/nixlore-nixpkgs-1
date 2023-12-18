From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `isabelle vscode` fails to open
Date: Mon, 18 Dec 2023 11:31:23 +0000
Message-ID: <275159.c1860224535@nixpkgs.nixlore.dev>
In-Reply-To: <275159@nixpkgs.nixlore.dev>
References: <275159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275159#issuecomment-1860224535
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this is a known issue, I don't use vscode and I did not have time to try to get that working. I would assume you would at least have to replace the bundled version of electron with the one from nixos, but possibly it requires rebuilding the custom vscode based off the nixos.

I won't have time to look into that any time soon
