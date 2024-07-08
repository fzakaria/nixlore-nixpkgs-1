From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.bitsandbytes
Date: Mon, 08 Jul 2024 22:15:44 +0000
Message-ID: <325609.c2215442911@nixpkgs.nixlore.dev>
In-Reply-To: <325609@nixpkgs.nixlore.dev>
References: <325609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325609#issuecomment-2215442911
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh!!! https://github.com/NixOS/nixpkgs/commit/530d5769d57e88bde975c5fefb9ecfcddba89742#diff-12d5872269fe05b4b44d02433ddaf5804f72b72ccda1c3b488d50684ba3cf889R94 was mean to be a `>>` not `>`... how on earth did this even pass the tests 🙈 

(i.e. I only meant to abuse python's imperative-ness to override `libcuda_dirs` and keep all other symbols intact...)
