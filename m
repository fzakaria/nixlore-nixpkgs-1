From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "drawio: update license"
Date: Mon, 24 Feb 2025 10:12:27 +0000
Message-ID: <384168.c2677958080@nixpkgs.nixlore.dev>
In-Reply-To: <384168@nixpkgs.nixlore.dev>
References: <384168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384168#issuecomment-2677958080
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for noticing.
I also agree.

I changed `licenses.unfree` to `licenses.unfreeRedistributable` since I feel it better describes the situation while still requiring explicit opt-in from users.
I added `asl20` as a second license since it is technically still involved. This does not change the opt-in behavior. If you feel that I should remove it again, please tell me.
I also added a comment in the code explaining the situation so nobody naive like me tries to change it to a free license again.
