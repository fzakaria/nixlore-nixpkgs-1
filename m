From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-psk11: disabling fapi no longer functions
Date: Thu, 03 Apr 2025 10:35:58 +0000
Message-ID: <391669.c2775290104@nixpkgs.nixlore.dev>
In-Reply-To: <391669@nixpkgs.nixlore.dev>
References: <391669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391669#issuecomment-2775290104
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty confident to confirm the issue is just having to explicitly disable fapi with `--with-fapi=no`
