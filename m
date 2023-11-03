From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Fri, 03 Nov 2023 03:54:54 +0000
Message-ID: <265056.c1791863663@nixpkgs.nixlore.dev>
In-Reply-To: <265056@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#issuecomment-1791863663
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Usually a programs.<name>.enable or services.<name>.enable nixos option is added that configures the required permissions.

Alright, I'll look into this tomorrow morning. Would this mean that it technically doesn't work on distros which aren't NixOS, and I should update `meta.platforms`?
