From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kDrive
Date: Sun, 07 Jun 2026 11:20:54 +0000
Message-ID: <380995.c4642343236@nixpkgs.nixlore.dev>
In-Reply-To: <380995@nixpkgs.nixlore.dev>
References: <380995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380995#issuecomment-4642343236
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @FelixLusseau,

That's very good to know! Congrats on making it work 🙂 I did try with the 3.8.4 before it was even released, but there was still some bugs. I'll have to try upgrading my derivation to use 3.8.5 and see how it goes!

I'll take a look at your derivation when I'll have some time, but from a quick look I can first see something not very clean: the way you (well the AI you used at least) built log4cplus with CMake is prone to error. I think it's much better to rely on the existing package in nixpkgs and only override the derivation builder (CMake instead of make) like I did in my version.

I didn't look further but at first glance I can see that there are a lot of work involving scripting rather than leveraging the toolchain.

There may be some good ideas in there though: like I said I only gave it a (really) quick look.

I'll let you know what are my thoughts in a few days (probably Monday or Tuesday evening).
