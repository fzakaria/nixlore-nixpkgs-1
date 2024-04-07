From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] texlive.bin.core: patch ttfdump buffer overflow, CVE 2024-25262
Date: Sun, 07 Apr 2024 12:48:58 +0000
Message-ID: <299583.c2041460169@nixpkgs.nixlore.dev>
In-Reply-To: <299583@nixpkgs.nixlore.dev>
References: <299583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299583#issuecomment-2041460169
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl the tests are passing (x86_64-darwin failed only because of timeout), this can be merged
