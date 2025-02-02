From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: Fix upstream issue with shared memory backing file creation
Date: Sun, 02 Feb 2025 15:19:46 +0000
Message-ID: <378844.c2629437979@nixpkgs.nixlore.dev>
In-Reply-To: <378844@nixpkgs.nixlore.dev>
References: <378844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378844#issuecomment-2629437979
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I wonder if in general we should simply downstream upstream patches that fix issues which are not completely crucial for the whole distribution. Have you considered applying this patch on your own flake / devShell / whatever? Upstream is pretty responsive and makes new releases pretty often from what I've seen, so unless you really think this can't wait, I'd prefer to wait for the next release.
