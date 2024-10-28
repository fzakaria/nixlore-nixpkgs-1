From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mud: init at 1.0.1
Date: Mon, 28 Oct 2024 21:23:47 +0000
Message-ID: <350895.c2442659197@nixpkgs.nixlore.dev>
In-Reply-To: <350895@nixpkgs.nixlore.dev>
References: <350895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350895#issuecomment-2442659197
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds just fine without `python3Packages.pytestCheckHook`

Yes, the hook will fail is the package has no test which is the case for this one.
Just get rid of it.
