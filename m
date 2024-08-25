From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddd: 3.3.12 -> 3.4.0
Date: Sun, 25 Aug 2024 00:35:03 +0000
Message-ID: <297360.c2308591273@nixpkgs.nixlore.dev>
In-Reply-To: <297360@nixpkgs.nixlore.dev>
References: <297360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297360#issuecomment-2308591273
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While `3.4.1` is building on `x64_64-darwin` I seem to be having stability issues at runtime. Would it be alright if I reverted to `3.4.0` and got this merged? @samueltardieu

As far as I can see, nobody is using ddd 3.3.12 on Darwin since it was not packaged. Would not that be bad for x86_64 users not to have the latest version just because Darwin users might see some instabilities? Would not it be better if it could be reported upstream by those users?
