From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats: add mkStructuredType
Date: Sun, 05 Oct 2025 14:19:39 +0000
Message-ID: <372501.c3369090702@nixpkgs.nixlore.dev>
In-Reply-To: <372501@nixpkgs.nixlore.dev>
References: <372501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372501#issuecomment-3369090702
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I think I was a bit unclear. None of the formats that use this helper function are explicitly setting `nullability = false` to disallow null values in the format, meaning that the option is not used yet and by extension not tested either. This is not a new format, just a helper for a common pattern among the existing ones.
