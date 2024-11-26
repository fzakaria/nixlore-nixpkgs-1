From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Tue, 26 Nov 2024 17:42:27 +0000
Message-ID: <356831.r2462253409@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#pullrequestreview-2462253409
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

How do you use this for situations where what you have is

- the install ISO + install key
- *.lic files defining license servers that you want to add to the package for  system-wide use

Does it expose any programs in bin (matlab, mex, mlint for example, or a script to enter the FHS env)? I don't see where but I'm also not too familiar with buildFHSEnv.

For comparison, I also recently wrote a package which does all of the above. https://github.com/NixOS/nixpkgs/compare/master...2xsaiko:nixpkgs:push-nuzoruwspqxl
