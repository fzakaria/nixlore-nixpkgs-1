From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pencil2d: enforced media plugin runtime dependencies
Date: Sun, 06 Jul 2025 19:37:52 +0000
Message-ID: <415260.c3042376023@nixpkgs.nixlore.dev>
In-Reply-To: <415260@nixpkgs.nixlore.dev>
References: <415260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415260#issuecomment-3042376023
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@scribblemaniac Sorry for the long wait — had some trouble with the exams but since that's now sorted, I'm back on track. The issue turned out to be dead simple to resolve — adding gstreamer's libav (ffmpeg) backend makes clips import and play properly, and keeps the application size to a minimum.

I pushed the relevant changes in just now, so hopefully they would go through without further ado.
