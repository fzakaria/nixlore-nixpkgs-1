From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.ddterm: Unable to find GJS
Date: Wed, 06 Dec 2023 00:43:49 +0000
Message-ID: <271803.c1841888467@nixpkgs.nixlore.dev>
In-Reply-To: <271803@nixpkgs.nixlore.dev>
References: <271803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271803#issuecomment-1841888467
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: Adding `gjs` to my `home-manager` configuration seems to fix it completely. Not sure exactly why `ddterm` doesn't pull that in by default.
https://github.com/TheRealGramdalf/.dotsv2/tree/b41062ce414ce35641523cc9fc7b17557eb9b169
