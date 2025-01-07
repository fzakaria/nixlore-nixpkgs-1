From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tivars: init at 0.9.2
Date: Tue, 07 Jan 2025 22:16:19 +0000
Message-ID: <371840.r2535482660@nixpkgs.nixlore.dev>
In-Reply-To: <371840@nixpkgs.nixlore.dev>
References: <371840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371840#pullrequestreview-2535482660
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `unittestCheckHook` to `nativeCheckInputs`: https://github.com/TI-Toolkit/tivars_lib_py/blob/v0.9.2/.github/workflows/package.yml#L36
