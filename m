From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpdocumentor: format with nixfmt-rfc-style; switch to buildComposerProject2
Date: Tue, 20 Aug 2024 21:34:41 +0000
Message-ID: <336145.c2299805021@nixpkgs.nixlore.dev>
In-Reply-To: <336145@nixpkgs.nixlore.dev>
References: <336145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336145#issuecomment-2299805021
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this is because reading files on a filesystem is not deterministic. I guess we will need to patch Composer to make sure the paths are sorted.
