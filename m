From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] libunistring: 1.1 -> 1.2
Date: Fri, 05 Jul 2024 04:08:56 +0000
Message-ID: <291282.r2159746836@nixpkgs.nixlore.dev>
In-Reply-To: <291282@nixpkgs.nixlore.dev>
References: <291282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291282#pullrequestreview-2159746836
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like eval in the base branch `staging` broke (staging-next is fine despite being merged 16 hours ago), so that'll probably solve itself when the next merge occurs. Let's merge this one since I was able to build it locally in the last base. Current base has perl broke.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
