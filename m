From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create `systemd.user.packages` option
Date: Wed, 25 Oct 2023 00:46:30 +0000
Message-ID: <263248.c1778293471@nixpkgs.nixlore.dev>
In-Reply-To: <263248@nixpkgs.nixlore.dev>
References: <263248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263248#issuecomment-1778293471
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@eclairevoyant Oh hmm. Maybe I don't understand what goes on when there is a combination of a package-provided and NixOS-defined user unit?~~

**Edit** I see, there is an upstream `systemd/system` vs `systemd/user` distinction also.
