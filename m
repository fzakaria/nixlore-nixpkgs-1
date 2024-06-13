From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffado: fix hash
Date: Thu, 13 Jun 2024 13:47:42 +0000
Message-ID: <318288.c2165729703@nixpkgs.nixlore.dev>
In-Reply-To: <318288@nixpkgs.nixlore.dev>
References: <318288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318288#issuecomment-2165729703
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that many other packages depend on this means that this pull request invalidates all their binaries.  That was the major point why it was delayed into the normal `staging` workflow.
