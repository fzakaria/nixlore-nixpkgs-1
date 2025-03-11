From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-server_4.91.1_=E2=86=92_4.96.2?=
Date: Tue, 11 Mar 2025 21:22:26 +0000
Message-ID: <361349.c2715736947@nixpkgs.nixlore.dev>
In-Reply-To: <361349@nixpkgs.nixlore.dev>
References: <361349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361349#issuecomment-2715736947
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I almost got it working, although I think there must be a better way.  Unfortunately the gulp step fails with `Invalid glob argument`, have not had time to figure it out.

**Edit**: actually I missed some more package.json files, that is probably it.

https://github.com/code-asher/nixpkgs/commit/345ea559447d4f86049e9f8a49ec16fc53d70574
