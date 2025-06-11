From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic: add autostart support
Date: Wed, 11 Jun 2025 18:46:40 +0000
Message-ID: <415581.c2963830602@nixpkgs.nixlore.dev>
In-Reply-To: <415581@nixpkgs.nixlore.dev>
References: <415581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415581#issuecomment-2963830602
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, nevermind. This PR only exists because I couldn't get the Calamares installer to autostart in the ISO (#402741) and I had wrongly assumed that the `autostart` feature was required for that. Rebasing that PR on top of this did get it working but that was because of `makeAutostartItem`, not enabling the `autostart` feature. My bad. And thank you for pointing it out!
