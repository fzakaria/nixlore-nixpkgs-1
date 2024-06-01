From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cacche (aarch64-darwin)
Date: Sat, 01 Jun 2024 22:20:17 +0000
Message-ID: <316520.c2143610884@nixpkgs.nixlore.dev>
In-Reply-To: <316520@nixpkgs.nixlore.dev>
References: <316520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316520#issuecomment-2143610884
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by #316524. The issue also happens on `x86-64-linux`. I have no idea why the hash changed. I did update and test build the update about 30 minutes after `ccache` itself was updated, so maybe they backported a change into the `4.10` release or something?
