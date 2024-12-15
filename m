From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVarsWith: fix checkPhase with dir set
Date: Sun, 15 Dec 2024 21:10:07 +0000
Message-ID: <365347.r2504708919@nixpkgs.nixlore.dev>
In-Reply-To: <365347@nixpkgs.nixlore.dev>
References: <365347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365347#pullrequestreview-2504708919
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I do wonder whether the `inherit (stdenv) shell` uses meant to be `runtimeShell`, but let's keep them as-is.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
