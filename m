From: "PABLEXWorld" <PABLEXWorld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewalld broken due to nftables
Date: Thu, 07 Mar 2024 15:53:26 +0000
Message-ID: <293778.c1983817157@nixpkgs.nixlore.dev>
In-Reply-To: <293778@nixpkgs.nixlore.dev>
References: <293778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293778#issuecomment-1983817157
X-GitHub-Login: PABLEXWorld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After hacking things together with `callPackage` instead of rebuilding the system, the PR got firewalld past this error. Now it's crashing at a later, unrelated stage, and I'll take it from here. Thanks and please get it merged!
