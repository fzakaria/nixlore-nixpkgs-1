From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_libgit2_1.7.1_=E2=86=92_1.7.2?=
Date: Tue, 13 Feb 2024 10:05:28 +0000
Message-ID: <288497.c1941030287@nixpkgs.nixlore.dev>
In-Reply-To: <288497@nixpkgs.nixlore.dev>
References: <288497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288497#issuecomment-1941030287
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently blocking some CI builds as cargo deny flags 1.7.1 as a security vulnerability. 

It looks like just changing the version in the derivation, and updating the hash, results in a successful bump.
