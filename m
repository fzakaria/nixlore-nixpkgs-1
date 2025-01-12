From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: fix build on Darwin
Date: Sun, 12 Jan 2025 18:23:18 +0000
Message-ID: <373252.c2585859146@nixpkgs.nixlore.dev>
In-Reply-To: <373252@nixpkgs.nixlore.dev>
References: <373252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373252#issuecomment-2585859146
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you say 2.95 won't need it, and the fix looks a bit mysterious from the first glance, should there be a comment about removing it later?

I guess without someone testing on Darwin we cannot say if it fixes anything (on Linux everything seems to work even without the patch)
