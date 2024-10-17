From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyqt6: 6.7.0.dev2404081550 -> 6.8.0.dev2410061818
Date: Thu, 17 Oct 2024 07:06:19 +0000
Message-ID: <348697.c2418731785@nixpkgs.nixlore.dev>
In-Reply-To: <348697@nixpkgs.nixlore.dev>
References: <348697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348697#issuecomment-2418731785
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be reasonable to update [the other PyQt components like WebEngine](https://riverbankcomputing.com/pypi/simple/) in the same PR, rather than leaving them in an inconsistent/broken state.

I don't really have time to add the other updated packages. I think it makes sense to merge this as soon as possible so that we can get a snapshot in hydra before they remove the package. Do you agree with this @emilazy or should we hold of?
