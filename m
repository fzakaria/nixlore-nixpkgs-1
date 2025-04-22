From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libpinyin due to Berkeley DB uid field in generated index files
Date: Tue, 22 Apr 2025 10:15:35 +0000
Message-ID: <398375.c2820852637@nixpkgs.nixlore.dev>
In-Reply-To: <398375@nixpkgs.nixlore.dev>
References: <398375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398375#issuecomment-2820852637
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Right, so you want to track replacing BDB in other packages in this ticket as well?
>
> This would be ideal. Other distros have similar tracking issues regarding BDB usage

Makes sense to me - but then perhaps the title should reflect that?

> every package that generates a Berkeley database is by definition unreproducible, it'd be good for us to catch up and remove/fix BDB in Nixpkgs.

That's only if the BDB is created in the build process, I think, right? Still, seems like a good direction.
