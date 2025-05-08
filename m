From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: patch shebang in build script
Date: Thu, 08 May 2025 11:10:55 +0000
Message-ID: <404992.c2862661981@nixpkgs.nixlore.dev>
In-Reply-To: <404992@nixpkgs.nixlore.dev>
References: <404992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404992#issuecomment-2862661981
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval on master

https://github.com/NixOS/nixpkgs/actions/runs/14904701472/job/41864305339

edit: fix in https://github.com/NixOS/nixpkgs/pull/405201
