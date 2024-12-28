From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: cannot set argument `installPath` relative to `$out`
Date: Sat, 28 Dec 2024 22:35:18 +0000
Message-ID: <368936.c2564521955@nixpkgs.nixlore.dev>
In-Reply-To: <368936@nixpkgs.nixlore.dev>
References: <368936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368936#issuecomment-2564521955
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean have a placeholder in the script that gets replaced with a string passed as an argument to `buildDotnetModule`? I think that would work. Would this raise security concerns as script injection is possible?
