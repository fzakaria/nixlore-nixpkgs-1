From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make{Script; Binary}Wrapper: log if target file does not exist
Date: Tue, 25 Feb 2025 02:32:25 +0000
Message-ID: <384765.c2680237972@nixpkgs.nixlore.dev>
In-Reply-To: <384765@nixpkgs.nixlore.dev>
References: <384765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384765#issuecomment-2680237972
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will already error if it doesn't exist, so this is just another check for a nicer error message?
> "Cannot wrap '$file' because it is not an executable file"

would still make me check `$file`...
