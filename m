From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Sat, 19 Jul 2025 14:18:14 +0000
Message-ID: <424177.c3092375535@nixpkgs.nixlore.dev>
In-Reply-To: <424177@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#issuecomment-3092375535
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building `mlx-lm` fails at `checkPhase` with errors like this:
>
>
>
> ```
> 
> mlx-lm> E           requests.exceptions.ConnectionError: (MaxRetryError('HTTPSConnectionPool(host=\'huggingface.co\', port=443): Max retries exceeded with url: /api/models/mlx-community/Qwen1.5-0.5B-Chat-4bit/revision/main (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x10519e350>: Failed to resolve \'huggingface.co\' ([Errno 8] nodename nor servname provided, or not known)"))'), '(Request ID: 129c8f00-6194-4a89-9170-89268528a7ab)')
> 
> ```
>
>
>
> I have `sandbox = relaxed`

What is this test about? If it needs network connection, it seems we should disable that
