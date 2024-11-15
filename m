From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: backport netrc regression fix
Date: Fri, 15 Nov 2024 20:08:08 +0000
Message-ID: <356133.r2439528910@nixpkgs.nixlore.dev>
In-Reply-To: <356133@nixpkgs.nixlore.dev>
References: <356133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356133#pullrequestreview-2439528910
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have to vendor the patch? Can we not use `fetchpatch2`?
