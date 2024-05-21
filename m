From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyocera-ecosys-3500-4500: init at 9.0
Date: Tue, 21 May 2024 13:03:28 +0000
Message-ID: <313244.c2122589827@nixpkgs.nixlore.dev>
In-Reply-To: <313244@nixpkgs.nixlore.dev>
References: <313244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313244#issuecomment-2122589827
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please follow the instructions at https://github.com/NixOS/nixpkgs/actions/runs/9165436983/job/25198875210?pr=313244

Done!

> Additionally, please add a commit that adds yourself as a maintainer.

Also done! I'd been wary of doing this as I didn't want to commit to significant ongoing work, but it looks like that's not likely in practice here.

> Finally, printer drivers often have `cups` somewhere in their name. Can I suggest `cups-kyocera-ecosys-3500-4500` as the package name?

I've gone for "cups-kyocera-3500-4500"; I'd initially started working on this to get drivers for my own Kyocera Ecosys printer, but the driver package includes drivers for several printers from different lines too. I have no idea what Kyocera's conventions are for naming their printers or packaging their drivers, but the common theme for this package seems to be them having 3500, 4000 or 4500 in the name.
