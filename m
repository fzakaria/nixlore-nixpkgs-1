From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmenu: 0.1.9 -> 0.1.9-unstable-2025-03-01
Date: Sat, 08 Mar 2025 11:39:12 +0000
Message-ID: <387736.r2669121103@nixpkgs.nixlore.dev>
In-Reply-To: <387736@nixpkgs.nixlore.dev>
References: <387736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387736#pullrequestreview-2669121103
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It is, as moving to directly can result in bugs/issues which may not occur if we are in a release tag. But if we find ourselves in a scenario, where cherry-picking commits becomes next to impossible due to conflicting commits, or in scenarios where we need to fetch multiple commits just to fetch one bugfix, it's better to move to unstable.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
