From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: perl540Packages.XMLSAX (cross-compilation)
Date: Tue, 24 Jun 2025 07:50:43 +0000
Message-ID: <419409.c2999209206@nixpkgs.nixlore.dev>
In-Reply-To: <419409@nixpkgs.nixlore.dev>
References: <419409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419409#issuecomment-2999209206
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny, @misuzu, @FliegendeWurst. From commit history I saw that you had some experience fixing cross-compilation in Perl? Could you please help me here? 👉👈 I have zero experience with Perl...

From what I understand, the issue may be caused by something trying to run aarch64 Perl interpreter on my 64-bit x86 CPU, which obviously fails.
