From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: link with --undefined-version on lld
Date: Sun, 28 Apr 2024 20:46:46 +0000
Message-ID: <307540.c2081649552@nixpkgs.nixlore.dev>
In-Reply-To: <307540@nixpkgs.nixlore.dev>
References: <307540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307540#issuecomment-2081649552
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this causes many rebuilds, shouldn't this be targeted to staging as per [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions)?
