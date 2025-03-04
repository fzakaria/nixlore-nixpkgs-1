From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] otb: init at 9.0.0
Date: Tue, 04 Mar 2025 13:32:14 +0000
Message-ID: <386719.c2697600123@nixpkgs.nixlore.dev>
In-Reply-To: <386719@nixpkgs.nixlore.dev>
References: <386719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386719#issuecomment-2697600123
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this PR has an older diff. It doesn't use `lib.cmakeBool` for instance.
