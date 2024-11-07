From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.6.3 -> 2.6.4
Date: Thu, 07 Nov 2024 09:57:07 +0000
Message-ID: <354155.c2461795245@nixpkgs.nixlore.dev>
In-Reply-To: <354155@nixpkgs.nixlore.dev>
References: <354155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354155#issuecomment-2461795245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Security fixes:
>   #915  CVE-2024-50602 -- Fix crash within function XML_ResumeParser
from a NULL pointer dereference by disallowing function
XML_StopParser to (stop or) suspend an unstarted parser.
A new error code XML_ERROR_NOT_STARTED was introduced to
properly communicate this situation.  // CWE-476 CWE-754
