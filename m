From: "JackPala" <JackPala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: no hardware acceleration for nvidia
Date: Sun, 25 May 2025 21:16:44 +0000
Message-ID: <401907.c2908086976@nixpkgs.nixlore.dev>
In-Reply-To: <401907@nixpkgs.nixlore.dev>
References: <401907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401907#issuecomment-2908086976
X-GitHub-Login: JackPala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update, it was NOT fixed in #378184 after testing

This is because of Ozone afaik

Disabling Ozone for Wayland will cause resizing issues that make the browser unusable without a restart - but you will get some hardware acceleration features

Enabling ozone makes the browser stable again but you lose all hardware acceleration and are left with software encoding and no webGPU things for 3.js and the like.
