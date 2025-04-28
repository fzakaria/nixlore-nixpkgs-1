From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Mon, 28 Apr 2025 22:44:46 +0000
Message-ID: <399356.c2836937510@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2836937510
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if wrapType2 is intended to work like that. 

I would argue that in cases where you need postExtract the package is more readable if 
extract and wrapAppImage are separated instead of using wrapType2.

I would say I did not work around the "missing" postExtract argument but used extract and wrapAppImage together as intended.

Is wrapType2 going to be deprecated?
