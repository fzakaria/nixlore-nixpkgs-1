From: "psionic-k" <psionic-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraStructuredConfig seems to be ignored when using linuxManualConfig
Date: Mon, 18 Aug 2025 00:13:09 +0000
Message-ID: <307014.c3194752891@nixpkgs.nixlore.dev>
In-Reply-To: <307014@nixpkgs.nixlore.dev>
References: <307014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307014#issuecomment-3194752891
X-GitHub-Login: psionic-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deleted two comments.  Root cause of issue was switching NixOS branches, one of which recommends upgrading to `structuredExtraConfig` and the other using `extraStructuredConfig`.   All is well
