From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.33.1 -> 0.34.0
Date: Tue, 02 Jan 2024 21:40:42 +0000
Message-ID: <278347.r1801128504@nixpkgs.nixlore.dev>
In-Reply-To: <278347@nixpkgs.nixlore.dev>
References: <278347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278347#pullrequestreview-1801128504
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Between `0.33.1` and `0.34.0`, the `date` field was added to `hyprctl version`.
https://github.com/hyprwm/Hyprland/compare/v0.33.1...v0.34.0#diff-4e3bd328e4c998f53b19da7639df45b2db63601be4b4343534880adfbeaa5840

Not sure if we can extract the date from the `src`, so we may want to hardcode it.
