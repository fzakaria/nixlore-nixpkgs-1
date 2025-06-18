From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-appraiser: init at 0.2.6, vscode-extensions.washan.cargo-appraiser: init at 0.2.2
Date: Wed, 18 Jun 2025 11:01:35 +0000
Message-ID: <410618.c2983733713@nixpkgs.nixlore.dev>
In-Reply-To: <410618@nixpkgs.nixlore.dev>
References: <410618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410618#issuecomment-2983733713
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I know there is nothing special about buildVscodeExtension, there is no need to use it

I just noticed vscode extensions should passthru `vscodeExtPublisher` `vscodeExtName` `vscodeExtUniqueId` see https://github.com/NixOS/nixpkgs/blob/c7661dfc33f947d81443ec911549e2d0f6414085/pkgs/applications/editors/vscode/extensions/vscode-utils.nix#L50C21-L50C71

I added
```
passthru = {
  vscodeExtPublisher = publisher;
  vscodeExtName = name;
  vscodeExtUniqueId = extId;
};
```

Sorry
