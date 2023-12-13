From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Wed, 13 Dec 2023 14:25:31 +0000
Message-ID: <273942.c1854014749@nixpkgs.nixlore.dev>
In-Reply-To: <273942@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#issuecomment-1854014749
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really like this attitude.

I understand, and I would prefer not to deny functionality, but this is an important discussion to have.

> to experiment with things or work on future contributions.

For experimentation, could you use `specialArgs` to provide your own library separately? That provides a very sparsely populated namespace, that won't interfere with the actual `lib`.

When it's ready for contribution, you really should fork it, and write tests that call your new function(s). Other Nixpkgs contributors don't have access to your use case, and even if your calls are open source, you can't require them to test their improvements using those calls.

> I don't think it's your life goal either to protect people

I guess I had that coming with my choice of words :). It is not a life goal, but it is a sub-goal of mine to help users make future proof choices. That's why I work on documentation every now and then, and help review contributions to `lib` and to the entrypoints (such as this). I don't have a monopoly on the truth though, so that's why we're having a conversation.
