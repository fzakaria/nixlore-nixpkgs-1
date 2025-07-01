From: "WJKPK" <WJKPK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kernel: cannot control the modules load order
Date: Tue, 01 Jul 2025 20:56:51 +0000
Message-ID: <420419.c3025491831@nixpkgs.nixlore.dev>
In-Reply-To: <420419@nixpkgs.nixlore.dev>
References: <420419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420419#issuecomment-3025491831
X-GitHub-Login: WJKPK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a change that does not guarantee backward compatibility. From my perspective some kind of warning about changes if `kernelModules` are declared would be helpful
