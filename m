From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi-mysql: mark as broken
Date: Wed, 27 Mar 2024 09:54:55 +0000
Message-ID: <299449.c2022349043@nixpkgs.nixlore.dev>
In-Reply-To: <299449@nixpkgs.nixlore.dev>
References: <299449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299449#issuecomment-2022349043
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to build it and it fails saying it can't find luadbi

Yes this is what I have as well.



> which is listed among the dependencies so sthg fishy is at play here. I will try to have a look to fix it rather than marking it as broken

Indeed, it is strange...
Ok let's leave it like this then.
