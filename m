From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add logging related options
Date: Mon, 29 Dec 2025 16:41:49 +0000
Message-ID: <332935.c3697004934@nixpkgs.nixlore.dev>
In-Reply-To: <332935@nixpkgs.nixlore.dev>
References: <332935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332935#issuecomment-3697004934
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, @shelvacu, for the review and for highlighting this issue.

The point is addressed. `logFormat` is now restricted to a fixed enumeration, including `custom`, and a separate `customLogFormat` option is used for user-defined formats.
