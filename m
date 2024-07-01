From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: remove shadow dependency
Date: Mon, 01 Jul 2024 19:47:19 +0000
Message-ID: <317786.c2200900507@nixpkgs.nixlore.dev>
In-Reply-To: <317786@nixpkgs.nixlore.dev>
References: <317786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317786#issuecomment-2200900507
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha good point. Sorry I got a bit too excited haha.
I had the need to compile tpm2-tss on macos (not to interact with a TPM directly but because it's required for makecredentials) for coworkers to be able to help, but I don't have access to a macos myself.
