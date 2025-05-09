From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waagent: 2.12.0.4 -> 2.13.1.1
Date: Fri, 09 May 2025 01:01:52 +0000
Message-ID: <404876.c2864806103@nixpkgs.nixlore.dev>
In-Reply-To: <404876@nixpkgs.nixlore.dev>
References: <404876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404876#issuecomment-2864806103
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what happens if both `Enable` and `UpdateToLatestVersion` are set? One risk is that users have set `Enable`, then this PR will merge a `UpdateToLatestVersion` into their config as well.

Referring the example in [FAQ](https://github.com/Azure/WALinuxAgent/wiki/FAQ#autoupdateenabled-vs-autoupdateupdatetolatestversion), when `AutoUpdate.Enable=y` is set, the behavior would be the same regardless of `AutoUpdate.UpdateToLatestVersion` value for compatibility.
