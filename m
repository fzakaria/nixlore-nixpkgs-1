From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomcat9: 9.0.97 -> 9.0.98, tomcat10: 10.1.33 -> 10.1.34
Date: Fri, 20 Dec 2024 19:49:27 +0000
Message-ID: <366253.c2557629159@nixpkgs.nixlore.dev>
In-Reply-To: <366253@nixpkgs.nixlore.dev>
References: <366253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366253#issuecomment-2557629159
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure about the 24.05 backport. There are quite a few deprecations in the meantime that at least I can't judge the impact of. The fix for the CVE also seems not trivial to patch manually.
