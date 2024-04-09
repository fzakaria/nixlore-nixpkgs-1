From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Supabase py
Date: Tue, 09 Apr 2024 22:22:11 +0000
Message-ID: <302714.c2046138898@nixpkgs.nixlore.dev>
In-Reply-To: <302714@nixpkgs.nixlore.dev>
References: <302714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302714#issuecomment-2046138898
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be one commit per added package, with the commit message as specified in `CONTRIBUTING.md`.

If the tests aren't in the pypi packages, have you tried pulling the source straight from github? Otherwise, what with these packages also not having `pythonImportsCheck`, they _will_ get broken without anyone noticing.
