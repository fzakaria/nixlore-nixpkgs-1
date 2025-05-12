From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Run OCR tasks in parallel
Date: Mon, 12 May 2025 18:01:24 +0000
Message-ID: <406517.c2873489085@nixpkgs.nixlore.dev>
In-Reply-To: <406517@nixpkgs.nixlore.dev>
References: <406517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406517#issuecomment-2873489085
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @OPNA2608, thank you for taking the time to work on this! It definitely looks interesting.

As the OCR functionality has been evolving incrementally, and you've contributed the latest piece, would you mind if we refactored the OCR-related code into a separate Python module? This would help streamline the machine.py class, reducing its complexity and making it easier to maintain with a simple function call.

Let me know what you think!
