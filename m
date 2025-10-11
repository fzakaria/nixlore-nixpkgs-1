From: "crosson" <crosson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: stuck in "Preparing Preview" when opening the print dialog
Date: Sat, 11 Oct 2025 02:27:42 +0000
Message-ID: <272907.c3392774614@nixpkgs.nixlore.dev>
In-Reply-To: <272907@nixpkgs.nixlore.dev>
References: <272907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272907#issuecomment-3392774614
X-GitHub-Login: crosson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this problem still exists today on an  updated version of firefox. The note above about changing print.prefer_system_dialog fixes it. But it raises the question. 

What is weird is that this all worked once, then stopped working. It's pretty dissapointing if we have to turn off print preview entirely just to get it to work.
