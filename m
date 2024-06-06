From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 3.1.0 -> 3.2.2
Date: Thu, 06 Jun 2024 19:50:21 +0000
Message-ID: <299269.c2153291296@nixpkgs.nixlore.dev>
In-Reply-To: <299269@nixpkgs.nixlore.dev>
References: <299269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299269#issuecomment-2153291296
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a failure to build `discourseAllPlugins` on nixos x86_64:
> 
> ```
> rake aborted!
> Gem::LoadError: can't activate ffi-1.15.5, already activated ffi-1.16.3 (Gem::LoadError)
> ```

Has this been fixed yet? If not, shouldn't we revert this PR ?
