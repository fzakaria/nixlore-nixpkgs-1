From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Fri, 29 Mar 2024 19:47:49 +0000
Message-ID: <299088.c2027672464@nixpkgs.nixlore.dev>
In-Reply-To: <299088@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#issuecomment-2027672464
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably be in the `by-name` namespace rather than under `os-specific/darwin`. If not there, then probably `build-support/setup-hooks`.

Otherwise, is there some clarification on what issue this change is addressing? There’s a couple of different conversations happening, so I’m not sure what direction this is going to take. If an `autoPatchMachoHook` is added, will it support the same features/options as `autoPatchelfHook`?
