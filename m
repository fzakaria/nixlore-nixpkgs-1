From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Mon, 10 Jun 2024 08:13:58 +0000
Message-ID: <303669.c2157651051@nixpkgs.nixlore.dev>
In-Reply-To: <303669@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#issuecomment-2157651051
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for the review, I've applied your suggestions:

- Moving `meta` at the end of the derivations.
- Directly using the `version` value instead of stringify it another time.
- Move `nativeCheckInputs` after `*BuildInputs`.
- Using `pytestCheckHook` instead of `pytest` in `nativeCheckInputs`.


For the `fixup` commits, I'll squash them later
