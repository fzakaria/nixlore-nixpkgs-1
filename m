From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 3.1.0 -> 3.2.2
Date: Mon, 27 May 2024 17:18:52 +0000
Message-ID: <299269.c2133854022@nixpkgs.nixlore.dev>
In-Reply-To: <299269@nixpkgs.nixlore.dev>
References: <299269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299269#issuecomment-2133854022
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a failure to build `discourseAllPlugins` on nixos x86_64:

```
rake aborted!
Gem::LoadError: can't activate ffi-1.15.5, already activated ffi-1.16.3 (Gem::LoadError)
```
