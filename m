From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap-exporter: Set persistent user
Date: Tue, 09 Jul 2024 10:02:09 +0000
Message-ID: <325796.r2165758627@nixpkgs.nixlore.dev>
In-Reply-To: <325796@nixpkgs.nixlore.dev>
References: <325796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325796#pullrequestreview-2165758627
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is most likely the wrong solution. Doesn't this give root to this unit?

The correct solution would be to set _in your deployment_ something like `SupplementaryGroups` to whatever group can go into `/run/secrets` and read the secret.
