From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda-toolkit for ollama
Date: Sun, 21 Apr 2024 04:02:33 +0000
Message-ID: <305583.c2067882415@nixpkgs.nixlore.dev>
In-Reply-To: <305583@nixpkgs.nixlore.dev>
References: <305583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305583#issuecomment-2067882415
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is related to #304924 in that it's fixed by the same pull request, #304736, which seems to have made it into an unstable release. You should be able to just update your unstable channel or flake input to get the fix.
