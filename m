From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cinny-desktop
Date: Wed, 20 Nov 2024 04:47:38 +0000
Message-ID: <357406.c2487431055@nixpkgs.nixlore.dev>
In-Reply-To: <357406@nixpkgs.nixlore.dev>
References: <357406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357406#issuecomment-2487431055
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't seem to fix this due to libayatana-appindicator not being found somehow?

This is because libappindicator-sys isn't being used anymore. It' just using the gtk3 bindings from here on out, apparently.
