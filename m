From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lensfun applications are missing
Date: Fri, 21 Jun 2024 20:36:14 +0000
Message-ID: <291860.c2183420804@nixpkgs.nixlore.dev>
In-Reply-To: <291860@nixpkgs.nixlore.dev>
References: <291860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291860#issuecomment-2183420804
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just so you know, we build the lens profiles of a (relatively) recent version of the repo when we build the package. I understand wanting to have the python tools, but if you read the package definition, you can just bump the hash of the master branch of lensfun, rebuild the package, and you'll have the latest lens definitions.
