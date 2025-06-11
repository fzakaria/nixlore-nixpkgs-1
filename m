From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-desktop: 5.15.2 -> 5.15.3
Date: Wed, 11 Jun 2025 09:34:21 +0000
Message-ID: <415423.c2961936669@nixpkgs.nixlore.dev>
In-Reply-To: <415423@nixpkgs.nixlore.dev>
References: <415423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415423#issuecomment-2961936669
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally both kcoreaddons and kimageformats should get built on darwin (kcoreaddons is actually used in cross platform code). Alternatively, kimageformats could get specified only on Linux while the bundled copy (with libavif/libheif/libjxl specified directly) get used on darwin just like with kcoreaddons now.
