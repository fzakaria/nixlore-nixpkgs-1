From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad: 2025.3 fails to build
Date: Sat, 01 Mar 2025 11:07:40 +0000
Message-ID: <385996.c2692147309@nixpkgs.nixlore.dev>
In-Reply-To: <385996@nixpkgs.nixlore.dev>
References: <385996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385996#issuecomment-2692147309
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you apply mullvad-vpn-binaries's pr?

I couldn't figure out how. I assumed that building mullvad-vpn will fetch that submodule anyway, so I should try updating it in mullvad-vpn instead. But even if I fetch the latest revisions where apisocks5 is removed, it still tries to clone the apisocks5 submodule, which is just weird.
