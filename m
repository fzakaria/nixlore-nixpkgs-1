From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Tue, 01 Apr 2025 06:55:22 +0000
Message-ID: <390431.c2768364017@nixpkgs.nixlore.dev>
In-Reply-To: <390431@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#issuecomment-2768364017
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kernelwernel I've updated to 2.1.1, thanks! However with this release the version check fails; the program reports version 2.1 when run with the `--version` flag. I've removed the version check for now, but it would be nice if it was reported correctly.
