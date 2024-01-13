From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sat, 13 Jan 2024 06:27:17 +0000
Message-ID: <275701.c1890340023@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1890340023
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I also correct when I say this works now because we are using a binary wrapper where we can set argv0 instead of the shell wrapper we had before.

No, we were using a binary wrapper before, I just added the `--inherit-argv0` flag to the invocation of makeWrapper.
