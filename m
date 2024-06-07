From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker build does not work
Date: Fri, 07 Jun 2024 07:15:05 +0000
Message-ID: <317765.c2154236736@nixpkgs.nixlore.dev>
In-Reply-To: <317765@nixpkgs.nixlore.dev>
References: <317765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317765#issuecomment-2154236736
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know why that is?

Docker in nixpkgs is built with docker-buildx support

> It seems like a poor choice to "override" a common command.

Not an override, it's an official plugin.
