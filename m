From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: can't open trash:///
Date: Thu, 29 May 2025 21:21:26 +0000
Message-ID: <412131.c2920617667@nixpkgs.nixlore.dev>
In-Reply-To: <412131@nixpkgs.nixlore.dev>
References: <412131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412131#issuecomment-2920617667
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~That means gvfs service is not running.~~ **Edit:** See https://github.com/NixOS/nixpkgs/issues/412131#issuecomment-2920745421 for more precise cause.

Other people have been [reporting](https://discourse.nixos.org/t/gvfs-user-services-not-starting-since-25-05/64924) this issue but so far I have been unable to consistently reproduce it.
