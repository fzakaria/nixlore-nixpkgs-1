From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Tue, 24 Oct 2023 04:20:48 +0000
Message-ID: <262469.c1776516830@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#issuecomment-1776516830
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I remember correctly, there are also many tests that do not access huggingface.

not really, and none of them are cheap esp on cpu.

i checked the other huggingface libs and they all use `pythonImportsCheck` so im doing the same.
