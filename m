From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-unwrapped: restore patch application
Date: Sat, 08 Mar 2025 17:24:46 +0000
Message-ID: <388153.r2669233432@nixpkgs.nixlore.dev>
In-Reply-To: <388153@nixpkgs.nixlore.dev>
References: <388153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388153#pullrequestreview-2669233432
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified with a fresh profile:

- extra features in `about:preferences` work and have proper l10n strings
- custom librewolf version with revision is displayed in about dialog
- librewolf prefs are configured (i.e. locked prefs are present)
- ublock origin extension and librewolf-supplied assets/config are installed

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
