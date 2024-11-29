From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-image-viewer: init at 0-unstable-2023-03-03
Date: Fri, 29 Nov 2024 15:48:54 +0000
Message-ID: <347323.c2508064172@nixpkgs.nixlore.dev>
In-Reply-To: <347323@nixpkgs.nixlore.dev>
References: <347323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347323#issuecomment-2508064172
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> feel free to suggest alternate descriptions if that's important to you.

I'm not terribly picky here, I just felt having per-script descriptions would be important for discoverability (e.g. on search.nixos.org) and for users to quickly see what the script is supposed to do (when deciding whether to try it)

> they're slightly long for typical nixpkgs descriptions, but not enough that it bothered me personally.

They seem fine to me as well; FYI, for cases where it is an issue I'd keep it to a single, short sentence, and plonk the long-form explanation in [`meta.longDescription`].

[`meta.longDescription`]: https://nixos.org/manual/nixpkgs/unstable/#var-meta-longDescription
