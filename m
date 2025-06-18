From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.migraphx: override oneDNN
Date: Wed, 18 Jun 2025 05:33:11 +0000
Message-ID: <416821.c2982745576@nixpkgs.nixlore.dev>
In-Reply-To: <416821@nixpkgs.nixlore.dev>
References: <416821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416821#issuecomment-2982745576
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems more fragile to randomly breaking the overriden version migtaphx uses on future bumps to the onednn package, or if caught requiring conditioning on finalAttrs.version or making the override more complicated.

What's the upside? Usually don't we remove these older versioned packages once there are no users?

----- Original message -----
Subject: Re: [NixOS/nixpkgs] rocmPackages.migraphx: override oneDNN (PR #416821)
Date: Saturday, 14 June 2025 16:50

@dotlambda <https://github.com/dotlambda> requested your review on: #416821 <https://github.com/NixOS/nixpkgs/pull/416821> rocmPackages.migraphx: override oneDNN.

—
Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/416821#event-18153149161>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAF7A2EU2TATOZ7UJYBVNZ33DSYLTAVCNFSM6AAAAAB7KRVHGWVHI2DSMVQWIX3LMV45UABCJFZXG5LFIV3GK3TUJZXXI2LGNFRWC5DJN5XDWMJYGE2TGMJUHEYTMMI>.
You are receiving this because your review was requested.Message ID: ***@***.***>
