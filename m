From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: 8.5.0 -> 8.6.0, build with libpsl
Date: Thu, 29 Feb 2024 05:23:36 +0000
Message-ID: <285295.c1970426344@nixpkgs.nixlore.dev>
In-Reply-To: <285295@nixpkgs.nixlore.dev>
References: <285295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285295#issuecomment-1970426344
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also brings Python into the curl closure:

❯ grep -R sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8  /nix/store/nwfsn1in46wmgn6ssm2j8famwis5yisz-libpsl-0.21.5
/nix/store/nwfsn1in46wmgn6ssm2j8famwis5yisz-libpsl-0.21.5/bin/psl-make-dafsa:#!/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/bin/python
