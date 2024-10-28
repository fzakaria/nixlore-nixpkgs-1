From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Mon, 28 Oct 2024 18:56:26 +0000
Message-ID: <351917.c2442383599@nixpkgs.nixlore.dev>
In-Reply-To: <351917@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#issuecomment-2442383599
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, then I'd say this looks good. Although you probably still want to refer to `stdenv.buildPlatform.system` instead of `stdenv.system`
