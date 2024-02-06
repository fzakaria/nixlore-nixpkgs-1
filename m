From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida: init at 16.1.6
Date: Tue, 06 Feb 2024 19:30:13 +0000
Message-ID: <267661.c1930616726@nixpkgs.nixlore.dev>
In-Reply-To: <267661@nixpkgs.nixlore.dev>
References: <267661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267661#issuecomment-1930616726
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this contains fewer hacks than my branch but I think it's actually because it's not producing the statically linked devkits, and also uses binary compilers. I can understand doing it either way. I'm surprised I didn't see their patched capstone or libdwarf though: are those getting in via some binary dependencies?
