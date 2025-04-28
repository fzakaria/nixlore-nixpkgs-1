From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: support linking "latest" version of all plugins (fixing NDK linking)
Date: Mon, 28 Apr 2025 11:51:53 +0000
Message-ID: <402391.r2799035106@nixpkgs.nixlore.dev>
In-Reply-To: <402391@nixpkgs.nixlore.dev>
References: <402391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402391#pullrequestreview-2799035106
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. Strikes me as a lot cleaner to have a specific enum for "latest" from an engineering perspective too. Well done :)

Tested to be working just fine. This looks so good to me that any minor issue there might be should be another PR.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
