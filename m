From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: OpenXr software refuses to launch/render
Date: Sat, 08 Mar 2025 06:21:04 +0000
Message-ID: <387590.c2708058767@nixpkgs.nixlore.dev>
In-Reply-To: <387590@nixpkgs.nixlore.dev>
References: <387590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387590#issuecomment-2708058767
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That one should work, are you overriding opencomposite in the wivrn package? Ex: `package = pkgs.wivrn.override { opencomposite = nixpkgs-xr.opencomposite};`
