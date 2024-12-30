From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add fonttools dependency
Date: Mon, 30 Dec 2024 17:54:02 +0000
Message-ID: <366152.r2525847886@nixpkgs.nixlore.dev>
In-Reply-To: <366152@nixpkgs.nixlore.dev>
References: <366152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366152#pullrequestreview-2525847886
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you remove `fonttools` from the `installCheckInputs`, since it is now a main build input.
