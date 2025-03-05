From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Wed, 05 Mar 2025 20:15:58 +0000
Message-ID: <387031.c2701969904@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#issuecomment-2701969904
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In 24.11 it looks like pixelorama is the only package that depends on godot_4-export-templates, and that version of Pixelorama breaks with Godot 4.4's templates

This seems to be the case in master as well.  It just exits after the splash screen without any obvious error (edit: actually this seems to be SIGSEGV).  I'm not sure if this is expected with 4.4, or if our build of 4.4 is broken somehow.
