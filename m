From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.llhttp`
Date: Thu, 17 Jul 2025 20:35:02 +0000
Message-ID: <420197.c3085393702@nixpkgs.nixlore.dev>
In-Reply-To: <420197@nixpkgs.nixlore.dev>
References: <420197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420197#issuecomment-3085393702
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected Nixpkgs’s `master` branch. It looks like cc9c34ff0d3db14f9801c6496eb4aa8b28a503a3 was the commit that introduced this issue.
