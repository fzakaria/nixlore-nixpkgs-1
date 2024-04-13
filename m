From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: expose `enableCET` as overridable argument, default `permissive`
Date: Sat, 13 Apr 2024 14:17:52 +0000
Message-ID: <288052.c2053659617@nixpkgs.nixlore.dev>
In-Reply-To: <288052@nixpkgs.nixlore.dev>
References: <288052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288052#issuecomment-2053659617
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle just to confirm -- with the mode set to `permissive`, CET-enabled programs are still able to `dlopen` non CET-enabled programs, correct? As an example, setting the mode to permissive won't break any programs loading proprietary libraries that are not CET-enabled (like CUDA).
