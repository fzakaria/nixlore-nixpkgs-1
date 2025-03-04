From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-ansi: init at unstable-2024-09-01
Date: Tue, 04 Mar 2025 19:58:42 +0000
Message-ID: <379684.r2658845900@nixpkgs.nixlore.dev>
In-Reply-To: <379684@nixpkgs.nixlore.dev>
References: <379684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379684#pullrequestreview-2658845900
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm, the passthru ordering after `meta` *does* look weird to me and is unconventional, but i am not blocking on that because it needs to get written into a style guide (https://github.com/NixOS/nixpkgs/issues/387072)

Reviewed-by: lf- <lf-@users.noreply.github.com>
