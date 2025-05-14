From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.append: Accept string for first argument
Date: Wed, 14 May 2025 16:47:48 +0000
Message-ID: <406887.c2880901948@nixpkgs.nixlore.dev>
In-Reply-To: <406887@nixpkgs.nixlore.dev>
References: <406887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406887#issuecomment-2880901948
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil I did read that document while I was preparing this. I'm not sure what the utility of a library of functions that only accept the path value type is if they can't accept `outPath`s (such as paths relative to flake inputs) or `builtins.path` results. Is there a way to convert string paths to path value types that I'm not aware of?
