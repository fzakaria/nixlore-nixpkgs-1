From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 20 Aug 2024 14:17:40 +0000
Message-ID: <335751.rc1723402554@nixpkgs.nixlore.dev>
In-Reply-To: <335751.r2248152149@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.r2248152149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1723402554
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/test-app/.gitignore b/pkgs/by-name/ca/cargo-tauri/test-app/.gitignore

I'm pretty against vendoring this app in nixpkgs. As an alternative, please make a repository for it and package that.
