From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Thu, 07 Nov 2024 11:49:00 +0000
Message-ID: <272838.c2462033812@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2462033812
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * python311Packages.shimmy

These confuse me a bit. AFAICS, `python3Packages.shimmy` does not depend on `python3Packages.tensorflow` or `python3Packages.keras` (the packages being touched by this PR), so I'm not sure what I could do about it. Am I missing something here?
