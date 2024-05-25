From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uv: jemalloc error on MacOS x86_64
Date: Sat, 25 May 2024 14:36:58 +0000
Message-ID: <306045.c2131297632@nixpkgs.nixlore.dev>
In-Reply-To: <306045@nixpkgs.nixlore.dev>
References: <306045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306045#issuecomment-2131297632
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like [the last update](https://github.com/NixOS/nixpkgs/pull/314447) has solved the bug.
I submitted #314617 to prevent this from happening again.
