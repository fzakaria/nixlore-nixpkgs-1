From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_code-cursor_0.45.14_=E2=86=92_0.46.9?=
Date: Thu, 06 Mar 2025 21:10:16 +0000
Message-ID: <387501.c2704948668@nixpkgs.nixlore.dev>
In-Reply-To: <387501@nixpkgs.nixlore.dev>
References: <387501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387501#issuecomment-2704948668
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #386176 

Cursor recently changed their build system so we can no longer download new versions. There are other options, none of them particularly good.

At the moment, they're not releasing 0.46.x across all supported platforms. Nix isn't made to have different versions per platforms in an update so I need to give them time to sort it out.

I have an email into Anysphere (cursor's parent company) to work out a better download solution. Until we have that, and a consistent release across all stable platforms, we're not able to move over.
