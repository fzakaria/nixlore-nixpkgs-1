From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add extraConfigPre option to prepend settings in PulseAudio module
Date: Sat, 22 Jun 2024 14:24:08 +0000
Message-ID: <318771.c2184052661@nixpkgs.nixlore.dev>
In-Reply-To: <318771@nixpkgs.nixlore.dev>
References: <318771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318771#issuecomment-2184052661
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not make the config content an option then use mkBefore and mkAfter to put stuff in the beginning or the end of file?
