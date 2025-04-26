From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightlight: init
Date: Sat, 26 Apr 2025 17:17:01 +0000
Message-ID: <400178.c2832449086@nixpkgs.nixlore.dev>
In-Reply-To: <400178@nixpkgs.nixlore.dev>
References: <400178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400178#issuecomment-2832449086
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested running `cargo update --verbose` on a fork of nightlight and it generally worked. You'll need to bump the `edition` field to `2024`. You could update `gio`, `time`, and `objc` to their latest versions, but you will need to make corresponding changes to the code.

@aspauldingcode I don't know what your time looks like these days, but if you have the time this could be a valuable learning project.
