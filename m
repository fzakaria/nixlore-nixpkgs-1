From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Sun, 09 Nov 2025 19:55:33 +0000
Message-ID: <363209.c3508776887@nixpkgs.nixlore.dev>
In-Reply-To: <363209@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#issuecomment-3508776887
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld @nikstur huh, I hadn't realised there was a bashless profile!

I've just added another commit that adds a `users.manageLingering` toggle, which I believe addresses this concern. I'm a bit wary about scope creep, but I can't think of a better way to do this without breaking the bashless profile.
