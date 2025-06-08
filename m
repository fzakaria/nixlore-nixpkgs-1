From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin, firefox-devedition-bin: remove
Date: Sun, 08 Jun 2025 02:44:27 +0000
Message-ID: <414510.rc2134355953@nixpkgs.nixlore.dev>
In-Reply-To: <414510.rc2134088363@nixpkgs.nixlore.dev>
References: <414510@nixpkgs.nixlore.dev> <414510.rc2134088363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414510#discussion_r2134355953
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -17,6 +17,8 @@
>  
>  - `base16-builder` node package has been removed due to lack of upstream maintenance.
>  
> +- `firefox-beta-bin` and `firefox-devedition-bin` are removed. Use `firefox-beta`, ``firefox-devedition`, or `firefox-bin` instead.

Fixed.
