From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauri-beta: init at 2.0.0-beta.17
Date: Fri, 03 May 2024 14:55:14 +0000
Message-ID: <308819.c2093185035@nixpkgs.nixlore.dev>
In-Reply-To: <308819@nixpkgs.nixlore.dev>
References: <308819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308819#issuecomment-2093185035
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also, you'll probably want to put this in `pkgs/by-name` and not `pkgs/development`. but I don't really know the protocol for dev tools

Sure but I kept it as the same thing since it adds a path to cargo so you can use `cargo tauri` as the previous job but just added a beta version.
