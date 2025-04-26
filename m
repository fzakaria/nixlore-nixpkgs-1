From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming-piper: allow w+x for onnxruntime
Date: Sat, 26 Apr 2025 19:54:41 +0000
Message-ID: <402111.c2832572795@nixpkgs.nixlore.dev>
In-Reply-To: <402111@nixpkgs.nixlore.dev>
References: <402111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402111#issuecomment-2832572795
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. In a recent update onnxruntime indeed made its stack w+x, which it was not on nixos-24.11.

Please update the comment and we can proceed.
