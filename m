From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode-extensions.reditorsupport.r
Date: Wed, 01 May 2024 15:33:47 +0000
Message-ID: <290471.c2088642259@nixpkgs.nixlore.dev>
In-Reply-To: <290471@nixpkgs.nixlore.dev>
References: <290471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290471#issuecomment-2088642259
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's that easy, why don't you do it yourself?

I don't need this extension specifically. But I have added all the extensions I needed.

> Okay, sorry for being a little snarky there. But I opened this issue the same day I first installed NixOS, so please forgive my former lack of knowledge. 

Sure.

> I'll take a look.

Have a look in:
https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/vscode/extensions/

Follow README.md and add extension to default.nix.

Git clone nixpkgs. Then, to build your extension, run:
> nix build .#vscode-extension.publisher.extension-name

Look forward your first PR then.

Have fun.
