From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.covidsymptom: fix build
Date: Tue, 04 Jun 2024 21:26:02 +0000
Message-ID: <317033.c2148442795@nixpkgs.nixlore.dev>
In-Reply-To: <317033@nixpkgs.nixlore.dev>
References: <317033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317033#issuecomment-2148442795
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `covidsymptomdata.R` is a script describing how to generate the files in `data/`. In fact, when you run it, it will recreate the identical rda files. The byte-compiling step would compile all the `*.R` files in the `R/` folder, including this one. 

Ah yes I see now why this is happening !


> It's good practice to include the script that generates your data, but I believe it shouldn't be in `R/`. I remember something like inst/data or something similar. 

I believe it should be going into `data-raw`.

>Anyway, I just remove that script, and it's good, I won't miss it.

Great!
