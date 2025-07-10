From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {rundeck, rundeck-cli}: switch to jre
Date: Thu, 10 Jul 2025 13:28:28 +0000
Message-ID: <424017.c3057465628@nixpkgs.nixlore.dev>
In-Reply-To: <424017@nixpkgs.nixlore.dev>
References: <424017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424017#issuecomment-3057465628
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Yes, that's perfectly true, following the closure of my PR.
JRE was rejected.
But I also heard your need to reduce the package size.
Using JRE isn't a problem for this app.
And I should also point out that Temurin doesn't add modules.
Also, I want to point out that I'm working on // integrating Temurin via the sources without the binaries.
This seems like a good long-term solution to me.
As it stands, Temurin is the right choice to simplify maintenance of both apps and, above all, avoid any compatibility issues or breakages like the ones you experienced.

Best Regards
