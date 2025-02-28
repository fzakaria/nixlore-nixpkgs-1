From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "Fix Xf86videointel driver immediate crash on NixOS (Mesa Patch Backport)"
Date: Fri, 28 Feb 2025 13:24:02 +0000
Message-ID: <385760.c2690644111@nixpkgs.nixlore.dev>
In-Reply-To: <385760@nixpkgs.nixlore.dev>
References: <385760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385760#issuecomment-2690644111
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 24.11 is already a major Mesa version behind, I'm not sure this fix will apply, or is needed there.

The patch is needed to fix both #342763 and #282155 on 24.11. So it is nessesary to either backport the patch or update to 25.01 on 24.11
