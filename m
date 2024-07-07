From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: introduce genJqStructuredSecretsReplacementSnippet, deprecate genJqSecretsReplacementSnippet
Date: Sun, 07 Jul 2024 08:18:54 +0000
Message-ID: <324955.c2212366686@nixpkgs.nixlore.dev>
In-Reply-To: <324955@nixpkgs.nixlore.dev>
References: <324955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324955#issuecomment-2212366686
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is not an ideal solution since end users can not choose between string or JSON secrets.

Even though I do not like the idea that users are able to choose between string and JSON secrets, especially with string as the default, I think it is the only backward compatible way.  

I also realize that my current implementation is actually a breaking change due to lack of a notification mechanism to tell users `genJqSecretsReplacementSnippet` is replaced with `genJqStructuredSecretsReplacementSnippet` and they should quote their secrets.

---

@linyinfeng Would you like to create a PR?
