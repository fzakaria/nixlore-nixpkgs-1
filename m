From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Fri, 29 Mar 2024 17:19:54 +0000
Message-ID: <299088.c2027516081@nixpkgs.nixlore.dev>
In-Reply-To: <299088@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#issuecomment-2027516081
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think it'd be worth me taking the existing fixDarwinDylibNames, this PR's darwin.fixDylibNames, merge them into a single `autoPatchMachoHook` and submitting that?

(And would that name make sense for the first half of that... are .dylib files considered machO files?)
