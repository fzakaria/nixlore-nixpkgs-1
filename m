From: "hrsto" <hrsto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip and fetchurl hash differs for the same file
Date: Mon, 23 Oct 2023 13:18:38 +0000
Message-ID: <262786.c1775176049@nixpkgs.nixlore.dev>
In-Reply-To: <262786@nixpkgs.nixlore.dev>
References: <262786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262786#issuecomment-1775176049
X-GitHub-Login: hrsto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bad for me. I guess I will have to make my own extract archive derivation on top of fetchurl then. By the way, do you happen to know how can i enable internet access for my own derivations such that they behave like fetchurl - being able to download files without specifying explicitly any safe modes?
