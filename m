From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "libreoffice: Add meta.mainProgram"
Date: Tue, 30 Jul 2024 20:10:44 +0000
Message-ID: <331143.c2259127129@nixpkgs.nixlore.dev>
In-Reply-To: <331143@nixpkgs.nixlore.dev>
References: <331143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331143#issuecomment-2259127129
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it is true that most use case scenarios suffer no penalty from being launched via libreoffice / soffice command name (opening files and scripting use work under generic name just as well as under the specific ones; for document creation indeed you need one more extra click; and the separate executables don't exist in any case)
