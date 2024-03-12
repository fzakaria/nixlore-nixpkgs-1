From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] filezilla: 3.66.4 -> 3.66.5
Date: Tue, 12 Mar 2024 07:20:33 +0000
Message-ID: <294587.c1990932280@nixpkgs.nixlore.dev>
In-Reply-To: <294587@nixpkgs.nixlore.dev>
References: <294587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294587#issuecomment-1990932280
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, sorry.

Build error for reference:

> configure: error: libfilezilla not found: Requested 'libfilezilla >= 0.46.0' but version of libfilezilla is 0.45.0

Checking if it's easy to fix or if I should revert now.
