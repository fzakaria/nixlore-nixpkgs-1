From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 18 Aug 2025 12:58:51 +0000
Message-ID: <425040.c3196704594@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3196704594
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that the problem is with the package request template itself but a miscommunication between maintainers and end users about the capacity of the former to maintain a package.

Yes, although NixOS is mostly for hackers/tinkerers, the expectation from end users and their experience with Nix/Nixpkgs can be very different. New users can enjoy NixOS starting with a simple configuration.nix following the installing manual without knowing too much about Nix/Nixpkgs/Packaging, when they found some software is missing and want to report back, what do we do? 

Provide a clear communication and a friendly reminder to lower expectations for such request due to the manpower and nature of community project is one way handle it.

Banning/discourage such request saying we only accept pr is another way. However this just gives a very bad impression saying that "Shut up! If you can code/can package, we welcome you. Otherwise don't bother with us!"

Can someone daily drive NixOS without even knowing the slightly idea of packaging a software? I think so. Do we just reject such users for wanting to report back what's missing in NixOS?
