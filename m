From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libdevil (affects ffmpeg-full)
Date: Mon, 06 May 2024 01:18:34 +0000
Message-ID: <309417.c2095045742@nixpkgs.nixlore.dev>
In-Reply-To: <309417@nixpkgs.nixlore.dev>
References: <309417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309417#issuecomment-2095045742
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending package should be a rather easy workaround via `-Wno-register` but I currently do not have access to a mac.
