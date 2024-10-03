From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: cache dir is not cleared upon version upgrade
Date: Thu, 03 Oct 2024 08:11:27 +0000
Message-ID: <346016.c2390791283@nixpkgs.nixlore.dev>
In-Reply-To: <346016@nixpkgs.nixlore.dev>
References: <346016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346016#issuecomment-2390791283
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I've not experienced this. One thing we *could* consider is a wrapper script that tries to grok what version the cache was generated for, and clear it before starting the app if that version doesn't match the current version - but I'd like to try and understand more about what caused this.

Could you post your config?
