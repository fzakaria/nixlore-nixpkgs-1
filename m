From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dub-to-nix,buildDubPackage: allow git-type dependencies
Date: Sat, 20 Apr 2024 18:04:38 +0000
Message-ID: <305582.c2067744482@nixpkgs.nixlore.dev>
In-Reply-To: <305582@nixpkgs.nixlore.dev>
References: <305582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305582#issuecomment-2067744482
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @\tomodachi94 by the way, are you planning on adding the Sideloader package to Nix pkgs?
> 
> Yes, I was, but feel free to PR it in yourself since you've packaged it already (though I am interested in being on the maintainers list).



I think it's better if you open the PR yourself, as that package out of scope for this PR and I don't have any IOS devices.
You can copy the derivation I've written if you want to.

By the way, I also tried using `qt-frontend`, but for some reason after prompting to download the apple APK it just locked up with a dialog box saying nothing.
The `dlangui-frontend` requires some patching around for `fontconfig`, probably, so I don't recommend it.
I think the `gtk-frontend` is good enough.
