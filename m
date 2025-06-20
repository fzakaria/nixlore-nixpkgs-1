From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] fluffychat: 1.26.1 -> 1.27.0
Date: Fri, 20 Jun 2025 17:53:35 +0000
Message-ID: <417793.c2992391821@nixpkgs.nixlore.dev>
In-Reply-To: <417793@nixpkgs.nixlore.dev>
References: <417793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417793#issuecomment-2992391821
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reporting the failure. Yes I didn't notice this when backporting it, and after some investigation, I found this is because flutter 3.32 on 25.05 is a pre-release version. I'm backporting the release version in https://github.com/NixOS/nixpkgs/pull/418484
