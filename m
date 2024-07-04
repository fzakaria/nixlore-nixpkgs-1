From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2 5.70 prints blank pages for Canon MF743CDW
Date: Thu, 04 Jul 2024 22:36:14 +0000
Message-ID: <310013.c2209616334@nixpkgs.nixlore.dev>
In-Reply-To: <310013@nixpkgs.nixlore.dev>
References: <310013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310013#issuecomment-2209616334
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usual reason for the driver not working in NixOS is that some files aren't where the driver expects them. 

Did you check whether printing works from another distribution? If so, try running something like `opensnoop` from bcc(-tools) to see which files the driver opens on the working distribution and compare the output on NixOS.
