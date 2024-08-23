From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNS python package does not recognize dependencies
Date: Fri, 23 Aug 2024 22:30:10 +0000
Message-ID: <336766.c2307886342@nixpkgs.nixlore.dev>
In-Reply-To: <336766@nixpkgs.nixlore.dev>
References: <336766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336766#issuecomment-2307886342
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to download its own version of esptool. We should patch the code to use the esptool package from Nixpkgs.
