From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 02:26:48 +0000
Message-ID: <289108.c1947662048@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947662048
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Samasaur1 could you try running this and uploading `ollama.log`?
``` sh
export OLLAMA_DEBUG=1; ollama serve &> ollama.log & ollama run dolphin-phi
```
It'll probably take a minute or two to download the model.
