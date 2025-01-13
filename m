From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-anthropic: init at 0.11
Date: Mon, 13 Jan 2025 17:23:37 +0000
Message-ID: <373495.r2547304606@nixpkgs.nixlore.dev>
In-Reply-To: <373495@nixpkgs.nixlore.dev>
References: <373495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373495#pullrequestreview-2547304606
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM as well, tested on NixOS with:
```
llm plugins                                                                                             
[
  {                                                                 
    "name": "llm-anthropic",                                                                                                            
    "hooks": [
      "register_models"                                             
    ],                                                                                                                                  
    "version": "0.11"                                                                                                                   
  }
] 
```

and after setting an API key with ` llm keys set anthropic` calls to `anthropic/*` models work.

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
