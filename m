From: "IceAmaura" <IceAmaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sched_ext kernel
Date: Fri, 19 Apr 2024 07:30:50 +0000
Message-ID: <305228.c2065946712@nixpkgs.nixlore.dev>
In-Reply-To: <305228@nixpkgs.nixlore.dev>
References: <305228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305228#issuecomment-2065946712
X-GitHub-Login: IceAmaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the sched_ext kernel requires a nightly Rust toolchain to build due to core::ops::Generator being an experimental nightly-only feature.
