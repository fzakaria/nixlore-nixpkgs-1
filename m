From: "iamcult" <iamcult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM does not inherit XKB layout
Date: Wed, 01 May 2024 21:46:07 +0000
Message-ID: <307882.c2089187283@nixpkgs.nixlore.dev>
In-Reply-To: <307882@nixpkgs.nixlore.dev>
References: <307882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307882#issuecomment-2089187283
X-GitHub-Login: iamcult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither of those 2 files store the KDE keyboard layout config, so I can't see why they'd work here. What I'm specifically looking for is for SDDM to inherit the keyboard layout (E.g. English (US)) that I set in my system locale OR some way to specifically declare keyboard layout in SDDM.
