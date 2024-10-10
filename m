From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal
Date: Thu, 10 Oct 2024 19:08:42 +0000
Message-ID: <347616.c2405847862@nixpkgs.nixlore.dev>
In-Reply-To: <347616@nixpkgs.nixlore.dev>
References: <347616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347616#issuecomment-2405847862
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair, I didn't notice the error either after having left ofborg to do its thing for a few days. I feel partially responsible, considering I'm the maintainer and marked a faulty PR as ready without checking it properly first.

Thank you for fixing some parts Sandro. I'll see what I can do about the build failures in the following days. I'm a bit hesitant to revert the commit because of the CVE fix, but I might have to resort to that if the entire package is broken beyond reasonable downstream repair. If so, I'll make sure to mark it as insecure.
