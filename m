From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: revert remove usages of aliases {build,host,target}Platform
Date: Tue, 19 Nov 2024 11:08:10 +0000
Message-ID: <357173.c2485408380@nixpkgs.nixlore.dev>
In-Reply-To: <357173@nixpkgs.nixlore.dev>
References: <357173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357173#issuecomment-2485408380
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn’t this going to break eval because you’re using aliases?
