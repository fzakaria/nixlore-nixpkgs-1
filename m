From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: cannot override default policies
Date: Sun, 20 Apr 2025 08:19:55 +0000
Message-ID: <400250.c2817058352@nixpkgs.nixlore.dev>
In-Reply-To: <400250@nixpkgs.nixlore.dev>
References: <400250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400250#issuecomment-2817058352
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There a PR that sets `extraPolicies` to a higher priority than `extraPoliciesFiles` (akin to `extraPrefs` and `extraPrefsFiles`): #398612
