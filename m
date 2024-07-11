From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `80d43970`
Date: Thu, 11 Jul 2024 18:54:21 +0000
Message-ID: <325146.c2223669825@nixpkgs.nixlore.dev>
In-Reply-To: <325146@nixpkgs.nixlore.dev>
References: <325146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325146#issuecomment-2223669825
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think these should ideally be synchronised
> why? these are separate projects authored by separated companies

I think in Nixpkgs `torch` is still the main user of `triton`, and I'm not aware of anyone consuming our `openai-triton` as a leaf node... so maybe synchronization isn't such a bad idea, idk
