From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge: misbehaving plugins
Date: Fri, 24 Jan 2025 02:32:34 +0000
Message-ID: <375460.c2611415831@nixpkgs.nixlore.dev>
In-Reply-To: <375460@nixpkgs.nixlore.dev>
References: <375460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375460#issuecomment-2611415831
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@DaKingof](https://github.com/DaKingof) Do you know the last commit of nixpkgs where it was still working? Wine staging was recently updated in [#368663](https://github.com/NixOS/nixpkgs/pull/368663), and it's very likely related.

I'm not sure but it's definitely pretty recent(within the last month or so for me). I tried changing to a different version of Wine through my locally stored nixpkgs and it still doesn't fix it so it definitely must be a change made to the derivation(or modules) and not Wine itself. I reverted to v9.21(which everyone says fixes the offset issue in Yabridge discord) by changing the version and hash alone didn't work. So I believe a change was made to the derivation itself that broke it. 

If you or anyone would like to confirm MIDI CAP is free to download(is is just a .dll and .clap file. No installation required). Also, I don't believe I made any changes locally that could have caused this. The only thing I've changed other than Wine to try to fix this was Bitwig so I could beta-test it. 

EDIT: I also tried reverting these changes you pointed out and I am still having the same issues. v9.22 also fails to know where my cursor is and Reason Rack no longer has a black box(so dxvk seems to be working now) but there is still an offset to the GUI as I can't click any elements in the UI.
