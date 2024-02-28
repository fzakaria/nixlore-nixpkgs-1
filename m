From: "jmarmstrong1207" <jmarmstrong1207@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxml: init at 0.20.3
Date: Wed, 28 Feb 2024 09:37:48 +0000
Message-ID: <292024.c1968585329@nixpkgs.nixlore.dev>
In-Reply-To: <292024@nixpkgs.nixlore.dev>
References: <292024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292024#issuecomment-1968585329
X-GitHub-Login: jmarmstrong1207
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, that problem might have been because of incorrect compiler settings when I was compiling the test cpp file. It compiles perfectly when I try compiling Planify v4.5 which requires Gxml!

I'll go ahead and add changes based on your reviews. First, I need to know these:
- What is the correct way to set the /include path? As I have said before, Planify v4.5 won't compile because it couldnt find <gxml/gxml.h>. Manually moving it to /include/gxml/gxml.h from /include/gxml-0.20/gxml/gxml.h fixes it, but doesn't seem like the correct way
- Could you explain further with your review about env attributes and __structuredAttrs? And which lines specifically are you talking about
