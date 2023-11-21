From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 13:02:39 +0000
Message-ID: <268746.c1820885550@nixpkgs.nixlore.dev>
In-Reply-To: <268746@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#issuecomment-1820885550
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``magma-cuda-static`` does not fail.
This PR isn't the cause of why ``magma-cuda`` is failing. Annoying, but we can solve this in another PR.
