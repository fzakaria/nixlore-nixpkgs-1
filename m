From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: move to pkgs/by-name
Date: Sun, 27 Apr 2025 08:34:00 +0000
Message-ID: <402169.r2797562275@nixpkgs.nixlore.dev>
In-Reply-To: <402169@nixpkgs.nixlore.dev>
References: <402169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402169#pullrequestreview-2797562275
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Doesn't trigger rebuild, and diff lgtm.

Would love to see `rec` -> `finalAttrs`, `repo = name` & `with lib;` being handled too to modernize the package

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
