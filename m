From: "aravindhv10" <aravindhv10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microphone not working on NixOS 24.11
Date: Sun, 23 Mar 2025 12:31:04 +0000
Message-ID: <365577.c2746185802@nixpkgs.nixlore.dev>
In-Reply-To: <365577@nixpkgs.nixlore.dev>
References: <365577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365577#issuecomment-2746185802
X-GitHub-Login: aravindhv10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case, someone is still following this bug, I managed to narrow it down to 2 files:

https://bugzilla.kernel.org/show_bug.cgi?id=219897

and get the sound working when I restored these 2 files from 6.12.13 to 6.12.19
