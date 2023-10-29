From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix build failure
Date: Sun, 29 Oct 2023 01:10:42 +0000
Message-ID: <263637.r1702876682@nixpkgs.nixlore.dev>
In-Reply-To: <263637@nixpkgs.nixlore.dev>
References: <263637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263637#pullrequestreview-1702876682
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks like it does fix the build, there is also an upstream issue opened about Python 3.11 live testing being broken, they mention a temporary fix at the moment : https://github.com/Azure/azure-cli/issues/27641

I will try and test if this workaround still works for version 2.53.1 (which is the latest to this day) however it'd be best to do the latest release test, after merging #263909

Reviewed-by: AkechiShiro <AkechiShiro@users.noreply.github.com>
