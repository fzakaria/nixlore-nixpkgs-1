From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: Cannot handle `io.element.desktop:` URL
Date: Thu, 15 May 2025 18:42:16 +0000
Message-ID: <407150.c2884754685@nixpkgs.nixlore.dev>
In-Reply-To: <407150@nixpkgs.nixlore.dev>
References: <407150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407150#issuecomment-2884754685
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I filed a bug against firefox, because it misleadingly told me it does not support the https url scheme any longer.

> The address wasn’t understood
> 
> Firefox doesn’t know how to open this address, because one of the following protocols (https) isn’t associated with any program or is not allowed in this context.
> 
>     You might need to install other software to open this address.

https://bugzilla.mozilla.org/show_bug.cgi?id=1966751
