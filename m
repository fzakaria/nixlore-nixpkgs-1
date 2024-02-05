From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 02:32:53 +0000
Message-ID: <285660.c1926119799@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1926119799
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the above review, if you want to replace it with another directory, you need to create the directory on the nixosModule side.
See below for details.
https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-1913130606
