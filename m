From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 07 Dec 2025 06:18:31 +0000
Message-ID: <423945.r3548862256@nixpkgs.nixlore.dev>
In-Reply-To: <423945@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#pullrequestreview-3548862256
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A lot of comments, some more a matter of personal preference than others.
- I think we don't need to include `publickey.asc` as a file after all
- In a few places it should say `attrPath` instead of `pname` (even though they are both equal to `"regina-normal"`)
- If we pass the current package version as an argument, the update script does not need to be "rebuilt" each time
