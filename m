From: "aryanjassal" <aryanjassal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.flax`
Date: Wed, 26 Jun 2024 06:51:52 +0000
Message-ID: <322586.c2190947310@nixpkgs.nixlore.dev>
In-Reply-To: <322586@nixpkgs.nixlore.dev>
References: <322586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322586#issuecomment-2190947310
X-GitHub-Login: aryanjassal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI if you want to use python 3.11 you'd have to explicitly use `python311Packages`.

I tried using `python311Packages`, `python312Packages` and even `python3Packages` but this issue remained on the two broken commits.
