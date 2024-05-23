From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Thu, 23 May 2024 12:51:37 +0000
Message-ID: <309130.c2127030964@nixpkgs.nixlore.dev>
In-Reply-To: <309130@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#issuecomment-2127030964
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault I know you previously maintained this package before it was marked broken and removed. Would you mind reviewing? 

After some sleuthing about with gdb and ghidra, I learned the segfault was due to the application needing and _old_ (like 8 years old) version of curl and openssl.
