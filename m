From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNS python package does not recognize dependencies
Date: Fri, 23 Aug 2024 12:44:26 +0000
Message-ID: <336766.c2307018884@nixpkgs.nixlore.dev>
In-Reply-To: <336766@nixpkgs.nixlore.dev>
References: <336766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336766#issuecomment-2307018884
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging a bit deeper it seems like the program is generating some python script in my config folder `.config/rnodeconf/update/1.72/esptool.py` which is executed outside of the context of the package. Any idea how to solve it?
