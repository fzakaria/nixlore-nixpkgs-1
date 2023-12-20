From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqitchPg does not work on NixOS 23.11
Date: Wed, 20 Dec 2023 15:48:58 +0000
Message-ID: <275647.c1864718277@nixpkgs.nixlore.dev>
In-Reply-To: <275647@nixpkgs.nixlore.dev>
References: <275647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275647#issuecomment-1864718277
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm still not able to reproduce on the commits you've provided. 

This seems like an impurity, do you have the environment variable PERL5LIB set somehow?
