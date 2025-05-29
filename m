From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Thu, 29 May 2025 15:39:58 +0000
Message-ID: <411459.c2919794111@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#issuecomment-2919794111
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the errors seem to be of the form of a mismatch between 0.25 and 0.26:

```
      > Checking runtime dependencies for llm_ollama-0.11a0-py3-none-any.whl
      >   - llm>=0.26a0 not satisfied by version 0.25
```

(Unrelated: Is there a way to have nixpkgs-review post an excerpt of the errors?)
