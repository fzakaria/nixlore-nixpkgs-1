From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Disable failing doCheck on aarch64-darwin
Date: Wed, 27 Nov 2024 01:17:24 +0000
Message-ID: <359214.c2502404513@nixpkgs.nixlore.dev>
In-Reply-To: <359214@nixpkgs.nixlore.dev>
References: <359214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359214#issuecomment-2502404513
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `error: builder for '/nix/store/kgd0bni68zzrya0r87kn3qfdl074sgjn-sbcl-2.4.4.drv' failed with exit code 1;`

Why is it building 2.4.4? Is this on Hydra somewhere? `master` only has 2.4.{6,9,10} afai can see
