From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-lsp-mcp: init at 0.6.0
Date: Tue, 02 Sep 2025 17:44:12 +0000
Message-ID: <424646.c3246250844@nixpkgs.nixlore.dev>
In-Reply-To: <424646@nixpkgs.nixlore.dev>
References: <424646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424646#issuecomment-3246250844
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that just running the `uv` command just works on latest nixpkgs:

```
uvx lean-lsp-mcp 
```

It launches the MCP server successfully so this PR is now redundant in a sense. Should I close @drupol?
