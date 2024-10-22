From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gradio: 4.44.1 -> 5.1.0
Date: Tue, 22 Oct 2024 20:06:26 +0000
Message-ID: <349625.r2386183318@nixpkgs.nixlore.dev>
In-Reply-To: <349625@nixpkgs.nixlore.dev>
References: <349625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349625#pullrequestreview-2386183318
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM !
If you have the patience, maybe go with:
- getting rid of `with lib;` in the `meta` attrs
- `nativeBuildInputs` -> `build-system` in `gradio`

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
