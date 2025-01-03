From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.9.0
Date: Fri, 03 Jan 2025 18:33:51 +0000
Message-ID: <367376.c2569653977@nixpkgs.nixlore.dev>
In-Reply-To: <367376@nixpkgs.nixlore.dev>
References: <367376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367376#issuecomment-2569653977
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...that was daft. I backed out 910f66b28b86f4747973d69f3c7693cdff3c7c26 because I'd interpreted the error I saw to mean the patch wasn't necessary. Turns out it just means the file the patch was applying to was in a different file.

Assuming it doesn't find any other problems, I'll push an updated branch as soon as my local build has finished.
