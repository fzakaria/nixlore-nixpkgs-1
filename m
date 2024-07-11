From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `80d43970`
Date: Thu, 11 Jul 2024 19:33:20 +0000
Message-ID: <325146.c2223728393@nixpkgs.nixlore.dev>
In-Reply-To: <325146@nixpkgs.nixlore.dev>
References: <325146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325146#issuecomment-2223728393
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think in Nixpkgs torch is still the main user of triton, and I'm not aware of anyone consuming our openai-triton as a leaf node... so maybe synchronization isn't such a bad idea, idk

iiuc we already keep the `triton` version within whatever constraints the current `torch` requires. are the version numbers between the triton and pytorch projects linked in some way? perhaps i'm missing something?
