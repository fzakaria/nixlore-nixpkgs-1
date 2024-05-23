From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espeak-ng: disable mbrola by default because it is very big
Date: Thu, 23 May 2024 01:25:26 +0000
Message-ID: <261281.c2126026670@nixpkgs.nixlore.dev>
In-Reply-To: <261281@nixpkgs.nixlore.dev>
References: <261281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261281#issuecomment-2126026670
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "A solution to this extreme closure size increase would be to split mbrola-voices into one package per language and make that depended on the configured locale. I do not have time to work on this, so I'd rather like to revert this than that every firefox user downloads a potential unused 0.7 GB." The proposed solution you had last time (on the revert pr) seems to be the best solution imo.

Is anyone working on this? :P
