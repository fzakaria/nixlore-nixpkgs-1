From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpclient refers to /usr/bin/gpservice
Date: Fri, 19 Dec 2025 13:36:23 +0000
Message-ID: <350111.c3675116772@nixpkgs.nixlore.dev>
In-Reply-To: <350111@nixpkgs.nixlore.dev>
References: <350111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350111#issuecomment-3675116772
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the new v2 packages - which it looks like you are using - my understanding is that you have to use CLI tools only, the GUI cannot be packaged.
> 
> The old v1 packages were replaced and can still be used as before. Not tested...

I see, thanks! It looks like the problem is that the GUI has some elements that are not open source? 
The old version packaged under `globalprotect-openconnect` is hitting a `marked as insecure` error in nixOS 25.11: https://discourse.nixos.org/t/unable-to-install-package-due-to-insecure-dependency-refusing-to-evaluate/70363 
But the CLI does work reliably.
