From: "myned" <myned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd-1.94.2
Date: Sat, 23 Mar 2024 21:03:33 +0000
Message-ID: <298150.c2016602314@nixpkgs.nixlore.dev>
In-Reply-To: <298150@nixpkgs.nixlore.dev>
References: <298150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298150#issuecomment-2016602314
X-GitHub-Login: myned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using the unstable channel, the [overlay](https://github.com/NixOS/nixpkgs/issues/298150#issuecomment-2015815945) still seems to be the best option until https://github.com/NixOS/nixpkgs/pull/298211 lands in unstable as otherwise it would require modifying the PAM module in addition to fprintd.
