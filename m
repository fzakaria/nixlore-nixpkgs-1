From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: reference 32-bit binaries only if multiArch
Date: Sun, 07 Apr 2024 17:16:43 +0000
Message-ID: <302172.c2041535313@nixpkgs.nixlore.dev>
In-Reply-To: <302172@nixpkgs.nixlore.dev>
References: <302172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302172#issuecomment-2041535313
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly should be pulled up? All the args? It's kind of weird how the wrapper has the less useful args and the builder has the user-visible args anyway.

The user-visible args are documented here: https://github.com/NixOS/nixpkgs/blob/0681bb85ca2a58d9c81842685ab6b4fb34ecac03/doc/build-helpers/special/fhs-environments.section.md?plain=1 ; it could be cleaned up though.
