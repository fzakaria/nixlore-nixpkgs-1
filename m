From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-component-tests: Remove top level attribute
Date: Mon, 16 Dec 2024 23:30:36 +0000
Message-ID: <364068.c2547122078@nixpkgs.nixlore.dev>
In-Reply-To: <364068@nixpkgs.nixlore.dev>
References: <364068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364068#issuecomment-2547122078
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we folded all tests back into home-assistant itself

That isn't the only option though. It's possible to have granularity without exposing it to the rest of the world. Afaik CI rebuild counts only include things exposed as their own attrs.

> Additionally, we'd lose the ability to granularly bisect component breakages.

Even if `home-assistant-component-tests` is removed you can still access individual tests through `home-assistant.tests.components`.
