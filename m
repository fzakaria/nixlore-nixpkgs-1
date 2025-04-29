From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Tue, 29 Apr 2025 09:33:39 +0000
Message-ID: <402318.c2838101856@nixpkgs.nixlore.dev>
In-Reply-To: <402318@nixpkgs.nixlore.dev>
References: <402318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2838101856
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the problem that I am hitting has been reported upstream already: [bugs.astron.com/view.php?id=622](https://bugs.astron.com/view.php?id=622)

Thanks @wolfgangwalther for finding that issue. In light of that, I am marking this PR as a draft, and perhaps in the near future we'll see a fix for the rest of the issue at upstream soon, which will can be added to this PR as well. You see it'll take time for the staging -> staging-next -> master cycle anyway, meaning you'll have to live with your local overlays a long time anyway.
