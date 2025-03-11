From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Tue, 11 Mar 2025 10:22:32 +0000
Message-ID: <380249.c2713545562@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-2713545562
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elikoga 
> I am not quite sure wether `cc-by-40 # geocities` is correct as the license for maxminds geo db

IANAL, but the README of https://github.com/GitSquared/node-geolite2-redist says:
> The databases themselves are provided by MaxMind under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)
> 
> For the library, see [LICENSE](https://github.com/GitSquared/node-geolite2-redist/blob/master/LICENSE).

They, however, also list limitations and have a full EULA: https://www.maxmind.com/en/geolite2/eula
Point 3 states:
> Subject to the terms and conditions of this Agreement, to the extent the Services contain any copyrightable elements those copyrightable elements are governed by the Creative Commons License.

Not sure what to make of this, if someone is more familiar with this I'd appreciate the help
