From: "AdoPi" <AdoPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: init at 0.5
Date: Mon, 25 Mar 2024 11:40:23 +0000
Message-ID: <298449.c2017812056@nixpkgs.nixlore.dev>
In-Reply-To: <298449@nixpkgs.nixlore.dev>
References: <298449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298449#issuecomment-2017812056
X-GitHub-Login: AdoPi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for your review!
I've done the changes.
The only thing I'm not 100% sure is the override of 
```
  configurePhase = ''
    ./autogen.sh
    ./configure --prefix=$out
  '';
```
To build this program, it needs to run ./autogen.sh before ./configure.

Is there a better way to do it with Nix? Like using a preConfigurePhase or something?
