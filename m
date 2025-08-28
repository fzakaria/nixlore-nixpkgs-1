From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Thu, 28 Aug 2025 14:21:40 +0000
Message-ID: <404663.c3233705751@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-3233705751
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IllustratedMan-code : Thank you very much. Your last code update solved my issue.
I used
multios-usb = (builtins.getFlake "github:IllustratedMan-code/MultiOS-USB/18c01021d768cacb56c1d7fdb7ba31d83dffd46d").packages.${pkgs.system}.default;
inside a let statement and then referenced multios-usb as an extra package in my nix code.
Works fine like that.
And regarding a merge in nixpkgs: a pull request for multios-usb in nixpkgs is a great idea. 
We can just let the NixOS community decide if they accept the blob (origin) risk for this package or not....
