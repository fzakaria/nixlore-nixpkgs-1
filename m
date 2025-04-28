From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Mon, 28 Apr 2025 12:30:55 +0000
Message-ID: <402167.c2835089103@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#issuecomment-2835089103
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, the tests themselves aren't bad, per se. It's just that something on our end might be triggering the failure when those types are missing. Not sure exactly why this happens, but I don't think we need to disable them entirely.

Ah alright, that makes sense.

> Seems that it [builds fine](https://github.com/NixOS/nixpkgs/pull/402167/checks?check_run_id=41236006708)

Yeah I saw [this](https://github.com/NixOS/nixpkgs/pull/402167/files#diff-db7d53c33c63a104eb0e15978044bd89cae36c922b0946225141ea73bba8cfc2L12-L13) and thought something was up but apparently those packages are stubs now anyways :)
