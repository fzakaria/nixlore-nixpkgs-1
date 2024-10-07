From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: monado
Date: Mon, 07 Oct 2024 22:43:39 +0000
Message-ID: <346273.c2398053545@nixpkgs.nixlore.dev>
In-Reply-To: <346273@nixpkgs.nixlore.dev>
References: <346273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346273#issuecomment-2398053545
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, the problem doesn't happen if `nixpkgs.config.cudaSupport` isn't set to true.
