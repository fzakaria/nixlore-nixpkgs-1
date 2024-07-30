From: "dragano" <dragano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: Expose $APPIMAGE
Date: Tue, 30 Jul 2024 13:58:12 +0000
Message-ID: <329652.c2258421334@nixpkgs.nixlore.dev>
In-Reply-To: <329652@nixpkgs.nixlore.dev>
References: <329652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329652#issuecomment-2258421334
X-GitHub-Login: dragano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The codeowners feature doesn't seem to be doing its job, so based on the commit history I'm pinging @symphorien and hope that's right. 🙈

How I debugged the issue: I did an `export APPIMAGE_DEBUG_EXEC=bash` in my shell and then ran an appimage. In the debug shell, it is easy to see that `$APPIMAGE` is not set. With my fix it is.
