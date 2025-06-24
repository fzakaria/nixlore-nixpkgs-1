From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.reditorsupport.r: install languageserver correctly
Date: Tue, 24 Jun 2025 20:34:49 +0000
Message-ID: <419610.c3001789187@nixpkgs.nixlore.dev>
In-Reply-To: <419610@nixpkgs.nixlore.dev>
References: <419610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419610#issuecomment-3001789187
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, sorry I was on mobile and I hadn't gotten around to changing the commit message yet. I thought you were talking about the line:

```
    jq '.contributes.configuration.properties."r.libPaths".default = [ "${languageserver}/library" ]' package.json | sponge package.json
```

And why _that_ was weirdly quoted. But yea, the original quoting of the commit message was just completely incorrect.
