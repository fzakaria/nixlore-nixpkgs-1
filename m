From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron cross-compilation failed
Date: Thu, 29 Feb 2024 15:16:57 +0000
Message-ID: <292346.c1971361201@nixpkgs.nixlore.dev>
In-Reply-To: <292346@nixpkgs.nixlore.dev>
References: <292346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292346#issuecomment-1971361201
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report.
Makes sense to me.

Will look into fixing this.
Should be fairly straight forward and was an oversight from me when I reviewed and merged the commit that broke it.

Sorry for that.

Unfortunately, due to time contrains and especially the lack of chromium maintainers (which electron depends on), we don't have many ressources to throw at always ensuring cross compilation works for chromium and electron.

So not only takes cross-compiling almost twice as much time to compile compared to native builds, it also might break from time to time.
