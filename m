From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootterm: init at 0.5
Date: Sun, 03 Nov 2024 10:01:20 +0000
Message-ID: <352951.c2453367102@nixpkgs.nixlore.dev>
In-Reply-To: <352951@nixpkgs.nixlore.dev>
References: <352951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352951#issuecomment-2453367102
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! Ofborg complains that `testVersion` is not found.

After grepping `testVersion` in `pkgs/by-name`, I see packages importing `testers` and using `testers.testVersion` instead.

I'll update my package and wait for Ofborg again.
