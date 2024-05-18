From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deluge fails to start with python error "pyasn1 0.6.0 ... requirement 'pyasn1<0.6.0,>=0.4.6'"
Date: Sat, 18 May 2024 18:54:45 +0000
Message-ID: <312717.c2118961347@nixpkgs.nixlore.dev>
In-Reply-To: <312717@nixpkgs.nixlore.dev>
References: <312717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312717#issuecomment-2118961347
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vcunat, yes f9e5f5d9d6e079b133ba8ae810eeb08438e0e16b looks very suspicious given the error message.  I don't know enough about python packaging to determine what needs to be updated for deluge specifically though; @domenkozar, @ebzzry, could you please take a look?
