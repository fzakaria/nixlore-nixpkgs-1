From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwjs, nwjs084: added versioning for the nwjs package
Date: Tue, 14 May 2024 08:30:54 +0000
Message-ID: <310809.c2109591116@nixpkgs.nixlore.dev>
In-Reply-To: <310809@nixpkgs.nixlore.dev>
References: <310809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310809#issuecomment-2109591116
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't marking something as insecure require a CVE or eqv.? Also, the packages I'm fixing by the downgrade don't even access the internet (almost), don't open arbitrary files etc. So most probably not exploitable regardless of the vulnerability.

You're correct but because nwjs includes both Chromium and NodeJS it could be susceptible to the same CVE's as both NodeJS and Chromium. Previously we have marked packages including either with their projects' CVE's.
