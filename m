From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: windsurf: support Windsurf Browser
Date: Sat, 14 Jun 2025 15:55:36 +0000
Message-ID: <416700.c2972845052@nixpkgs.nixlore.dev>
In-Reply-To: <416700@nixpkgs.nixlore.dev>
References: <416700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416700#issuecomment-2972845052
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### For the Windsurf team

What we'll need:
1. A download endpoint where we can either ask for the release matching windsurf's latest stable release.
2. A list of the extra dependencies so we can package them with the browser.

We _might_ be able to get this from the Playwright script, but I'd rather not reverse-engineer this. Ideally, if we can chat with the Windsurf team, we could (hopefully) layer this on the standard Chromium builder.
