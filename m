From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multicharge: 0.3.1 -> 0.5.0
Date: Wed, 09 Apr 2025 08:31:10 +0000
Message-ID: <397097.c2788785712@nixpkgs.nixlore.dev>
In-Reply-To: <397097@nixpkgs.nixlore.dev>
References: <397097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397097#issuecomment-2788785712
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks TbLite and CP2K as well as xTB in NixOS-QChem, which are the reasons Multicharge is here. They are all three likely to adopt Multicharge 0.4.0 in the next releases. Until then, we should mark this PR as draft.

cc @markuskowa
