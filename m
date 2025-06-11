From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop : unsupported key ring, the database cannot be opened
Date: Wed, 11 Jun 2025 07:19:19 +0000
Message-ID: <415765.c2961524904@nixpkgs.nixlore.dev>
In-Reply-To: <415765@nixpkgs.nixlore.dev>
References: <415765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415765#issuecomment-2961524904
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/410555#issuecomment-2948830229 for a workaround. The root cause is an upstream electron bug. 

https://github.com/electron/electron/issues/47436
