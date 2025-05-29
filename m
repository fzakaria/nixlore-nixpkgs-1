From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_15.virtualbox
Date: Thu, 29 May 2025 21:11:01 +0000
Message-ID: <412144.c2920593305@nixpkgs.nixlore.dev>
In-Reply-To: <412144@nixpkgs.nixlore.dev>
References: <412144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412144#issuecomment-2920593305
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, most of the missing headers are located in the "include/" folder.

I don't know where the "the-linux-kernel.h" header is.
