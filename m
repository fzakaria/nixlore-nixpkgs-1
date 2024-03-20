From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add openssh as input and fix path to the ssh(1) executable
Date: Wed, 20 Mar 2024 10:12:24 +0000
Message-ID: <297154.c2009196417@nixpkgs.nixlore.dev>
In-Reply-To: <297154@nixpkgs.nixlore.dev>
References: <297154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297154#issuecomment-2009196417
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can override it even if you keep the name as it is.  Just `got.override { openssh = something; }`

I'm not sure about conventions around this in nixpkgs.  Probably nothing restrictive.
