From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bambu-studio, orca-slicer: prevent collision of LICENSE
Date: Wed, 24 Apr 2024 10:27:42 +0000
Message-ID: <306391.r2019492066@nixpkgs.nixlore.dev>
In-Reply-To: <306391@nixpkgs.nixlore.dev>
References: <306391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306391#pullrequestreview-2019492066
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This would fix the problem - I'm perfectly fine with it 👍
I'm not sure, if I like that we are hard coding the same fix 2 times. We could solve it by using finalAttributes.pname 🤔
However: I don't think we need to discuss this detail as long as this PR solves the current issue.
Thank you!

Reviewed-by: MayNiklas <MayNiklas@users.noreply.github.com>
