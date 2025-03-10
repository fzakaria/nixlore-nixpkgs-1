From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: make version and source overridable
Date: Mon, 10 Mar 2025 15:49:47 +0000
Message-ID: <388715.c2711051114@nixpkgs.nixlore.dev>
In-Reply-To: <388715@nixpkgs.nixlore.dev>
References: <388715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388715#issuecomment-2711051114
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

petsc has many overridable options, downstream packages might want tweak thouse options while also changing the source,
but overrideAttr then override make it very ugly.
Also, ffmpeg and kernel accept args version and source overridable.
