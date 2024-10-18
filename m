From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotosocial: 0.16.0 -> 0.17.0
Date: Fri, 18 Oct 2024 09:55:03 +0000
Message-ID: <348762.c2422020123@nixpkgs.nixlore.dev>
In-Reply-To: <348762@nixpkgs.nixlore.dev>
References: <348762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348762#issuecomment-2422020123
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> upstream gotosocial is still built explicitly with golang 1.22 here: https://github.com/superseriousbusiness/gotosocial/blob/main/go.mod#L3.

That is the minimum go version, not the version that is explicitly required.
