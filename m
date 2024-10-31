From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: upower-1.90.4 (from master branch after staging was merged #348827)
Date: Thu, 31 Oct 2024 08:06:17 +0000
Message-ID: <352556.c2449271319@nixpkgs.nixlore.dev>
In-Reply-To: <352556@nixpkgs.nixlore.dev>
References: <352556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352556#issuecomment-2449271319
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've seen something like this in the past and it was transient, disappearing after a retry or two.  Though yes, it's nice to fix such flakiness, too.  I tried now locally and it succeeded on the first try (on x86_64-linux).
