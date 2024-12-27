From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: octavePackages.ltfat (darwin)
Date: Fri, 27 Dec 2024 17:06:37 +0000
Message-ID: <368187.c2563879578@nixpkgs.nixlore.dev>
In-Reply-To: <368187@nixpkgs.nixlore.dev>
References: <368187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368187#issuecomment-2563879578
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested your suggestion @paparodeo, and I also got ltfat building and running. I ran ltfat through its tests (though it is a **very** small test suite), and things went fine.

I'm going to go through and rebuild and test all packages to see if removing `--enable-link-all-dependencies` really does not break anything in Octave or any add-on package.
