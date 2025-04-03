From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: check paths in pathWith with hasStorePathPrefix
Date: Thu, 03 Apr 2025 16:37:20 +0000
Message-ID: <387304.c2776372393@nixpkgs.nixlore.dev>
In-Reply-To: <387304@nixpkgs.nixlore.dev>
References: <387304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387304#issuecomment-2776372393
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it acceptable to check the path with `hasStorePathPrefix`, which involves converting the option value to a path, or should I try to find an alternative solution that only operates on strings?
