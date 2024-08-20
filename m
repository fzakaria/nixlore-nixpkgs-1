From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.aerosandbox: init at 4.2.5; python312Packages.neurafoil: init at 0.2.3
Date: Tue, 20 Aug 2024 01:26:01 +0000
Message-ID: <326696.r2246803312@nixpkgs.nixlore.dev>
In-Reply-To: <326696@nixpkgs.nixlore.dev>
References: <326696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326696#pullrequestreview-2246803312
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I guess `nativeBuildInputs = [ pytestCheckHook ];` could be added to neuralfoil.

I've been able to run https://peterdsharpe.github.io/AeroSandbox/tutorial/ in jupyter-lab, so this LGTM

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
