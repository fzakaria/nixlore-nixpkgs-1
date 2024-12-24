From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.plugins: extend update script for source builds
Date: Tue, 24 Dec 2024 11:09:41 +0000
Message-ID: <366290.r2521839090@nixpkgs.nixlore.dev>
In-Reply-To: <366290@nixpkgs.nixlore.dev>
References: <366290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366290#pullrequestreview-2521839090
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still needed to ensure `version` and `buildNumber` in sync, I think we can also grab build number for a version number in `https://www.jetbrains.com/updates/updates.xml`.
