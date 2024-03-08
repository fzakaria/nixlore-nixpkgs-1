From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Fri, 08 Mar 2024 21:39:15 +0000
Message-ID: <293452.c1986457354@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1986457354
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The problem of the irrelevant FOD hashes can be solved by embedding version or rev into the name of the FOD. The store path will change every time the version changes, forcing a re-fetch.
> 
> just want to let you know this has been tried several times before.

Are there some PR about these attempts? What obstacles did they encounter?
