From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcsh: 2.0.5 -> 2.0.6
Date: Sat, 30 Dec 2023 09:01:58 +0000
Message-ID: <277684.c1872487226@nixpkgs.nixlore.dev>
In-Reply-To: <277684@nixpkgs.nixlore.dev>
References: <277684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277684#issuecomment-1872487226
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could also be bumped to 2.0.7 with no changes but the checksum. The quick fix for the build system shouldn't affect the standard way of building at all, only the special config that generates a system independent portable script was affected.
