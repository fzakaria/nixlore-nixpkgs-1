From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry
Date: Wed, 01 May 2024 13:31:09 +0000
Message-ID: <308213.c2088468455@nixpkgs.nixlore.dev>
In-Reply-To: <308213@nixpkgs.nixlore.dev>
References: <308213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308213#issuecomment-2088468455
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/307505 that looks related to me. 
The 24.04 channel currently has 0.22.1 and the PR is reverting that back to 0.21.7, as the merge was not intended. 
It should hopefully work again after the next channel bump, if i am correct.
