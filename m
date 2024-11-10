From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: 0.9.27 -> 0.9.28
Date: Sun, 10 Nov 2024 01:59:58 +0000
Message-ID: <342725.c2466545237@nixpkgs.nixlore.dev>
In-Reply-To: <342725@nixpkgs.nixlore.dev>
References: <342725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342725#issuecomment-2466545237
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

r-ryantm shouldn't even attempt to update the AWS packages IMO. They usually are updated en masse because individual AWS packages often introduce breaking changes that require them all to be updated in lockstep.
