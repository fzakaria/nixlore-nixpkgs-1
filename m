From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mujoco: 3.1.5 -> 3.1.6
Date: Wed, 05 Jun 2024 14:22:51 +0000
Message-ID: <317365.c2150154181@nixpkgs.nixlore.dev>
In-Reply-To: <317365@nixpkgs.nixlore.dev>
References: <317365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317365#issuecomment-2150154181
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree, this is quite annoying. There was no change in the deps for this specific update.
Sure, there might be a better way. However, the releases don't happen too often so I don't mind checking.

To this end, perhaps we should add a comment to the derivation (somewhere around `version`) to point out this TODO item when updating.
