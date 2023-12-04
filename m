From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: move asserts to broken to unbreak eval
Date: Mon, 04 Dec 2023 19:20:40 +0000
Message-ID: <272085.r1763206806@nixpkgs.nixlore.dev>
In-Reply-To: <272085@nixpkgs.nixlore.dev>
References: <272085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272085#pullrequestreview-1763206806
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't check but I think that `broken` would be evaluated before `cudnn` so we should be OK

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
