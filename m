From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libirecovery
Date: Wed, 16 Jul 2025 18:53:17 +0000
Message-ID: <422441.c3079895996@nixpkgs.nixlore.dev>
In-Reply-To: <422441@nixpkgs.nixlore.dev>
References: <422441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422441#issuecomment-3079895996
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that in this derivation we also don't expose a proper group name for the udev rule. Since this rule exists to allow users to access the devices, shouldn't we make this a proper value? I imagine there must be an accompanying module to go along with it, or perhaps we can just use one of the generic groups like `input`?
