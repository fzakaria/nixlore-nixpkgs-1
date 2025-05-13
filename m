From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcevcdec: 3.3.5 -> 3.3.7
Date: Tue, 13 May 2025 16:07:11 +0000
Message-ID: <403935.c2877138813@nixpkgs.nixlore.dev>
In-Reply-To: <403935@nixpkgs.nixlore.dev>
References: <403935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403935#issuecomment-2877138813
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, to me it looks like they store `self.build = {'date': datetime.datetime.now().strftime("%a %d %b %Y"),` unconditionally (`cmake/tools/version_files.py`, Line 225).
Whether they use that variable is not immediately obvious.
