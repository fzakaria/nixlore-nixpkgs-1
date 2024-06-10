From: "BhasherBEL" <BhasherBEL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-awatcher: init at 0.2.7
Date: Mon, 10 Jun 2024 16:08:42 +0000
Message-ID: <315864.rc1633502398@nixpkgs.nixlore.dev>
In-Reply-To: <315864.rc1633257386@nixpkgs.nixlore.dev>
References: <315864@nixpkgs.nixlore.dev> <315864.rc1633257386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315864#discussion_r1633502398
X-GitHub-Login: BhasherBEL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-awatcher/Cargo.lock b/pkgs/by-name/aw/aw-awatcher/Cargo.lock

Because based on [the documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md) and my experiments, it's not working as there is Cargo `git` dependencies.
