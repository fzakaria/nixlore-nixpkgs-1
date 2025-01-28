From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris can't run games with ProtonGE installed from ProtonUpQt
Date: Tue, 28 Jan 2025 15:43:01 +0000
Message-ID: <372422.c2619368458@nixpkgs.nixlore.dev>
In-Reply-To: <372422@nixpkgs.nixlore.dev>
References: <372422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372422#issuecomment-2619368458
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried all that too, in addition to adding the umu package (nixpkgs, 'official' flake, and Matt's flake) as an extra packages to the Lutris FHSenv, which didn't do anything differently. For comparison, Heroic works with no issues utilizing all of the above package sources when added to the FHSenv.

My guess is it's something with the Lutris package in nixpkgs.
