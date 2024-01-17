From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioccheck: fix build
Date: Wed, 17 Jan 2024 21:07:22 +0000
Message-ID: <281457.c1896706193@nixpkgs.nixlore.dev>
In-Reply-To: <281457@nixpkgs.nixlore.dev>
References: <281457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281457#issuecomment-1896706193
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the PR and build the pkg, it does work, however the tool has been archived and will not receive upstream updates, I believe : https://github.com/ranguli/ioccheck

Please just implement the quick changes and please justify the usage of `pythonRelaxDeps`, and I'll review one last time, I'll then approve if everything is good.
