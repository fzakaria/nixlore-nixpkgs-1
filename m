From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.8.5 -> 2.8.6
Date: Tue, 27 Feb 2024 22:01:52 +0000
Message-ID: <291876.r1904900841@nixpkgs.nixlore.dev>
In-Reply-To: <291876@nixpkgs.nixlore.dev>
References: <291876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291876#pullrequestreview-1904900841
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Just calling out for anyone who stumbles across breaking change from this update. 

>Due to newly introduced configs, JSONC option { "temperatureUnit": "C" } has been changed to { "temp": { "unit": "C" } }

Reviewed-by: khaneliman <khaneliman@users.noreply.github.com>
