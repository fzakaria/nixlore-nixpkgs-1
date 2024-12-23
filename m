From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vmware-horizon-client "The connection to the remote computer failed"
Date: Mon, 23 Dec 2024 05:26:29 +0000
Message-ID: <367060.c2558934561@nixpkgs.nixlore.dev>
In-Reply-To: <367060@nixpkgs.nixlore.dev>
References: <367060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367060#issuecomment-2558934561
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not maintaining this package anymore, as I'm not easily able to test connecting to a desktop with it.
You could try adding `libpng` to `targetPkgs` in this package, or just removing the line of code that deletes the bundled version.
