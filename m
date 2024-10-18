From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder: fails to record
Date: Fri, 18 Oct 2024 23:47:28 +0000
Message-ID: <349648.c2423379874@nixpkgs.nixlore.dev>
In-Reply-To: <349648@nixpkgs.nixlore.dev>
References: <349648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349648#issuecomment-2423379874
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it cant be wrapped, as getcap is run on the wrapper and the wrapper itself doesn't have the capability set. An update to version 4.2.3 is needed to fix it in a nice way I guess.
