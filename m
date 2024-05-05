From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: add `meta.mainProgram`
Date: Sun, 05 May 2024 08:11:19 +0000
Message-ID: <309195.r2039613342@nixpkgs.nixlore.dev>
In-Reply-To: <309195@nixpkgs.nixlore.dev>
References: <309195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309195#pullrequestreview-2039613342
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The recursion should be removed in favour of `finalAttrs`.
