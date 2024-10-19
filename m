From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 10:03:49 +0000
Message-ID: <349360.c2423736409@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2423736409
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about using `black --max-length 79` to ensure pep8 compliance & flake8 E501 rule?
> It would also make the diff easier to read in split mode (as it is ~90 chars)

Maybe later.
Before that, I would like to see if there's even a demand for this new fetcher.
