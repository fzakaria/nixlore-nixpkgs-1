From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocenaudio fails to build on NixOS 23.11
Date: Wed, 20 Mar 2024 18:06:31 +0000
Message-ID: <297504.c2010282977@nixpkgs.nixlore.dev>
In-Reply-To: <297504@nixpkgs.nixlore.dev>
References: <297504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297504#issuecomment-2010282977
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by backporting this: https://github.com/NixOS/nixpkgs/pull/287500 which I've just initiated here: https://github.com/NixOS/nixpkgs/pull/297506
