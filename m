From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Thu, 18 Jan 2024 09:58:18 +0000
Message-ID: <275947.c1898156014@nixpkgs.nixlore.dev>
In-Reply-To: <275947@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#issuecomment-1898156014
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think you should have done so for the changes to cc-wrapper, especially with junk like `TODO:` ... cc-wrapper is a high-traffic area, and it's a lot of work to keep it from becoming more of a mess than it already is. 

Noted. I had explained my cost/benefit assessment above. I'm happy to put some time into cleaning up at least the mess I have introduced before it reaches any release.

And thanks for the feedback!
