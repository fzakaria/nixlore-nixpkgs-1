From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Fri, 09 May 2025 19:21:54 +0000
Message-ID: <402179.c2867675472@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-2867675472
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that #395466 is not sufficient to fix this: yt-dlp will return the error: "Impersonating chrome133a is not supported"

This appears to be due to an outdated version of curl-impersonate-chrome, which does support the new impersonate targets requested by yt-dlp.
 
@GGG-KILLER: Could you update curl-impersonate-chrome to fix this issue?
