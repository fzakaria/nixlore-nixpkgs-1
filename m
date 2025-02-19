From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11 backport] nodejs_22: 22.13.1 -> 22.14.0
Date: Wed, 19 Feb 2025 10:52:59 +0000
Message-ID: <381155.c2668279205@nixpkgs.nixlore.dev>
In-Reply-To: <381155@nixpkgs.nixlore.dev>
References: <381155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381155#issuecomment-2668279205
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We would need to update SQLite to 1.39.0, or downgrade to 1.37.1, or patch 1.38.0 somehow. EDIT: that was done with #381741

(assuming you meant 1.49.0/1.47.1/1.48.0 in your comment)

@aduh95 But that doesn't explain the build failure on stable, right? stable seems to be on sqlite 1.46.1.
