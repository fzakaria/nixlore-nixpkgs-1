From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycdio: drop nose dependency
Date: Sat, 10 Aug 2024 04:11:10 +0000
Message-ID: <330695.c2279048746@nixpkgs.nixlore.dev>
In-Reply-To: <330695@nixpkgs.nixlore.dev>
References: <330695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330695#issuecomment-2279048746
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change sources to the GitHub repo andadopted the package

Sadly tests are indeed not found when setting `"test/"` to `pytestFlagsArray`
