From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2025.1 -> 2025.1.2
Date: Tue, 13 May 2025 04:28:04 +0000
Message-ID: <405101.c2875017311@nixpkgs.nixlore.dev>
In-Reply-To: <405101@nixpkgs.nixlore.dev>
References: <405101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405101#issuecomment-2875017311
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that some plugins that use JCEF (markdown, Amazon Q, etc) we may need to bump JCEF as they seem currently broken. PR for that: https://github.com/NixOS/nixpkgs/pull/406654
If timing works, we could potentially update the JDK / JCEF along with this PR.
