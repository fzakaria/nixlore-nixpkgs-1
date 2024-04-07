From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add meta.repository (resurrected)
Date: Sun, 07 Apr 2024 16:23:07 +0000
Message-ID: <301947.r1985125951@nixpkgs.nixlore.dev>
In-Reply-To: <301947@nixpkgs.nixlore.dev>
References: <301947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301947#pullrequestreview-1985125951
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the approach makes sense, I would try to see if `builtins.tryEval` is usable and has no performance impact.
