From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvsp: init at 3.41.0
Date: Sun, 03 Nov 2024 23:47:16 +0000
Message-ID: <353536.c2453624218@nixpkgs.nixlore.dev>
In-Reply-To: <353536@nixpkgs.nixlore.dev>
References: <353536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353536#issuecomment-2453624218
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uhm.. i'm pretty sure my package is properly formatted.. not according to nixfmt but comparing it to other packages... is nixfmt really the defacto or is it fine the way it is?

Also some thoughts about my custom phases:

OpenVSP comes packaged for Ubuntu and RPM based and on normal linux file structures it puts all its packages into /opt. I just extract the ones that I want. It's also a bit finicky because of it's urgent needs to package dynamic libraries. Any suggestions are appreciated.

Edit: Ah, finally figured it out while packaging another package. using nixfmt is not sufficient. using nixfmt-rfc-style is the way.. that's a bit weird, but alright.
