From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama-rocm
Date: Fri, 27 Sep 2024 17:51:14 +0000
Message-ID: <344182.c2379782083@nixpkgs.nixlore.dev>
In-Reply-To: <344182@nixpkgs.nixlore.dev>
References: <344182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344182#issuecomment-2379782083
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problems with crashing aren't nix problems, they're crappy amd driver issues.  It doesn't crash if you don't load models close to the max vram available... obviously it shouldn't crash if you do, but amd... so yeah 😄
