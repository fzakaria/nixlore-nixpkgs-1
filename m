From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.astroid: 3.0.1 -> 3.0.2
Date: Fri, 12 Jan 2024 18:28:38 +0000
Message-ID: <280519.c1889767296@nixpkgs.nixlore.dev>
In-Reply-To: <280519@nixpkgs.nixlore.dev>
References: <280519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280519#issuecomment-1889767296
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For aarch64-linux on staging I still see the following test failure, even with this change:

Ok, that makes sense. I have no idea why it suddenly worked when I made the change.
I removed the commit. `astroid` works fine either way.
