From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Wed, 21 May 2025 12:51:14 +0000
Message-ID: <384974.c2897856782@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2897856782
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very strange to consciously and willingly creating known bugs and support issues.
> 
> That's fine - any and all NixOS will simply be sent to NixOS for support.

While we do appreciate upstream maintainers chiming in and of course try to be in good standing with the upstream projects we package, the *arr projects do have a history of ignoring security issues (such as the [EOL of a certain .NET version](https://github.com/NixOS/nixpkgs/issues/360592)) and we have a certain responsibility for the software we ship to NixOS users. It generally is a red flag if an upstream project so heavily pushes towards using their own binaries. I do not want to assume malintent, but I would suggest stopping with the accusations of intentionally introducing bugs into software. Of course you are entitled to refuse support to whomever, as just like our work on nixpkgs your work on the upstream projects is a passion-driven hobby.
