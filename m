From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpy-cli: init at 1.1.0
Date: Fri, 29 Mar 2024 08:22:39 +0000
Message-ID: <291422.c2026861057@nixpkgs.nixlore.dev>
In-Reply-To: <291422@nixpkgs.nixlore.dev>
References: <291422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291422#issuecomment-2026861057
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems complete to me now.

mmmh when I look at other python derivation, `pythonImportsCheck` only contains the module it is importing. Therefore, I would ask to only have `httpy` in `pythonImportsCheck`.
