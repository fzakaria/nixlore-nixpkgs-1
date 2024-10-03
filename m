From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.tensorflow: use tensorflow-bin by default
Date: Thu, 03 Oct 2024 22:26:10 +0000
Message-ID: <345658.c2392444905@nixpkgs.nixlore.dev>
In-Reply-To: <345658@nixpkgs.nixlore.dev>
References: <345658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345658#issuecomment-2392444905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see how this patch is tempting given the crude tools we have, but I think having `python3Packages.tensorflow` evaluate into `tensorflow-bin` is wrong and misleading. It would have been sufficient to modify the behaviour of `callPackage ({tensorflow, ...}: ...) { }` (DI), not `python3Packages.tensorflow` (attribute access)

Thanks for the recommendation.
Unfortunately, I don't really see what you mean. You don't suggest to override all necessary `callPackages` calls manually ?
Is there a way to do so globally ?
