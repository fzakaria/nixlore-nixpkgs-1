From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gensim: relax scipy dep, disable on 3.12
Date: Sun, 03 Nov 2024 13:00:21 +0000
Message-ID: <352711.c2453419858@nixpkgs.nixlore.dev>
In-Reply-To: <352711@nixpkgs.nixlore.dev>
References: <352711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352711#issuecomment-2453419858
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the notice and creating this issue. I investigated a bit more and found out that the 4.3.3 source package on pypi is what is causing the trouble. If I build from the original sources it works with Python 3.12.
PR incoming.
