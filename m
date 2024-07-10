From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb
Date: Wed, 10 Jul 2024 12:47:41 +0000
Message-ID: <321226.c2220426403@nixpkgs.nixlore.dev>
In-Reply-To: <321226@nixpkgs.nixlore.dev>
References: <321226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321226#issuecomment-2220426403
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building mongodb got much much worse in April, but that seems to be fixed and back to just "bad" about a week ago.  
> 
> 
> 
> On unstable now it seems to run into Python3.12 issues and doesn't build at all as mentioned in https://stackoverflow.com/questions/77401730/modulenotfounderror-no-module-named-imp

I opened a PR https://github.com/NixOS/nixpkgs/issues/325961
