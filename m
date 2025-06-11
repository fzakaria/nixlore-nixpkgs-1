From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.concurrent-log-handler: 0.9.26 -> 0.9.28
Date: Wed, 11 Jun 2025 11:57:22 +0000
Message-ID: <415763.c2962399057@nixpkgs.nixlore.dev>
In-Reply-To: <415763@nixpkgs.nixlore.dev>
References: <415763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415763#issuecomment-2962399057
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some kind of breaking change, as the version number implies (not)
```
  File "/build/source/src/paperless/settings.py", line 14, in <module>
    from concurrent_log_handler.queue import setup_logging_queues
ModuleNotFoundError: No module named 'concurrent_log_handler.queue'
```
