From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Mon, 04 Mar 2024 15:19:06 +0000
Message-ID: <291451.c1976824248@nixpkgs.nixlore.dev>
In-Reply-To: <291451@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#issuecomment-1976824248
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @shad0wcrawl3r Interesting that the download is timing out for you - it looks to be the same and works for me. Also, can you try the `.deb` in the commit?
> 
> I have not tried to build a package from deb before. So it might take me a while to tinker around with stuff before I can do that. I will try to test the deb package and let you know if I am successful though.

It's in the first commit of this PR - I tried building deb first but ran into the login issue but then tried the appimage with the same issue, so I pushed both. Just try and run the first commit and let me know of any errors you find -- maybe it is something with my packaging.
