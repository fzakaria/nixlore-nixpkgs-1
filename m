From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Thu, 15 Aug 2024 01:09:05 +0000
Message-ID: <334730.c2290202506@nixpkgs.nixlore.dev>
In-Reply-To: <334730@nixpkgs.nixlore.dev>
References: <334730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334730#issuecomment-2290202506
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting the commit and trying to build again with the current master does _not_ fix the problem. Presumably some dependency update broke it. I'll try to bisect it down.
