From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: fix `tests` eval
Date: Fri, 29 Dec 2023 19:42:18 +0000
Message-ID: <277590.c1872302842@nixpkgs.nixlore.dev>
In-Reply-To: <277590@nixpkgs.nixlore.dev>
References: <277590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277590#issuecomment-1872302842
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped `, devpod` import as there already is a `rec { devpod = ... ` name we could use. Noticed by Philip Taron.
