From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Tue, 06 Oct 2026 08:35:13 +0000
Message-ID: <356387.c6012522697@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-6012522697
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this is planned for 26.11 release, and if im understanding it correctly it would mean the open packages should be migrated until 2026-10-26. 

And at least for Kodi (the last package that uses pcre-cpp) it doesn't seem like there will be a release soon (imho) https://github.com/xbmc/xbmc/milestone/177

Is the goal here to make this happen and package pre releases and workarounds or will this be moved to next release? //fyi @Scrumplex @yayayayaka
