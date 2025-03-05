From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Wed, 05 Mar 2025 14:06:53 +0000
Message-ID: <387031.c2701049489@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#issuecomment-2701049489
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `godot_4-export-templates` is supposed to be updated in tandem with `godot_4`, as it references `godot_4.version` in its construction 

In 24.11 it looks like `pixelorama` is the only package that depends on `godot_4-export-templates`, and that version of Pixelorama breaks with Godot 4.4's templates
