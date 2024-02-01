From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Thu, 01 Feb 2024 10:13:09 +0000
Message-ID: <285249.c1920971547@nixpkgs.nixlore.dev>
In-Reply-To: <285249@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#issuecomment-1920971547
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thx! As you may have noticed, torchvision, torchvision-bin, and torchaudio-bin also need to be updated.

Absolutely ! But for this, I first need to fix `torch` and `torch-bin`  which both fails for weird reasons...
