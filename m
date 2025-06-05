From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileFindRule: patch for CVE-2011-10007
Date: Thu, 05 Jun 2025 15:51:36 +0000
Message-ID: <414219.r2900879874@nixpkgs.nixlore.dev>
In-Reply-To: <414219@nixpkgs.nixlore.dev>
References: <414219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414219#pullrequestreview-2900879874
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> A file handle is opened with the 2 argument form of `open()` allowing an attacker controlled filename to provide the MODE parameter to `open()`, turning the filename into a command to be executed. 

What a complete footgun of an API!

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
