From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire: fix incorrect hash
Date: Fri, 10 May 2024 21:19:58 +0000
Message-ID: <310416.c2105284686@nixpkgs.nixlore.dev>
In-Reply-To: <310416@nixpkgs.nixlore.dev>
References: <310416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310416#issuecomment-2105284686
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i get different hash yet again

```
error: hash mismatch in fixed-output derivation '/nix/store/d4xkbcflm2clw4nl4ix60c4lhka5hz9x-frostwire-desktop-deps-6.6.7-build-529.drv':
         specified: sha256-T3XYnTboPzq2KoR6H4yZj0ZrTZImptz7XhzfyIOlP/E=
            got:    sha256-VtmgU3IBDet6xVZMJutOEV8YRN1xK9HBaxh3cNbF854=

```
