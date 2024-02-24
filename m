From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Sat, 24 Feb 2024 23:50:00 +0000
Message-ID: <290808.c1962759871@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1962759871
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is unlikely to work, since building the JDK from source on Darwin requires Xcode. Also, `openjdk` is actually `zulu` on Darwin for this, so `jdk.overrideAttrs` wouldn't produce what you want.
