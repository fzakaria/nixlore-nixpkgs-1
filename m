From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set PAPERLESS_SECRET_KEY
Date: Thu, 19 Oct 2023 18:35:04 +0000
Message-ID: <261867.c1771515767@nixpkgs.nixlore.dev>
In-Reply-To: <261867@nixpkgs.nixlore.dev>
References: <261867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261867#issuecomment-1771515767
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had another bug confusing `[ -e ... ]` and `[ -z ... ]` because I didn't consult a manual when I wrote this if statement. Fixed now, this should be ready.
