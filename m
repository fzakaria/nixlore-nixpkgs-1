From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycli: disable checkPhase to fix build
Date: Sat, 19 Oct 2024 16:54:48 +0000
Message-ID: <349710.c2424077807@nixpkgs.nixlore.dev>
In-Reply-To: <349710@nixpkgs.nixlore.dev>
References: <349710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349710#issuecomment-2424077807
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/JohnRTitor/nixpkgs/commit/78c26604c126c8c173f7e5aef7320ebc4ae17607

Attempted like this but the checks are still failing. Overriding the attrs seem not stable, ie. can break if paramiko derivation changes.

Can we have a older version of paramiko I wonder.
