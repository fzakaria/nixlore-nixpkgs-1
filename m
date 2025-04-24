From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove references to older emacsen
Date: Thu, 24 Apr 2025 01:26:23 +0000
Message-ID: <389689.r2789094021@nixpkgs.nixlore.dev>
In-Reply-To: <389689@nixpkgs.nixlore.dev>
References: <389689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389689#pullrequestreview-2789094021
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`emacs-macport` is still 29.4 so I am afraid we have to do this cleaning with the assumption that Emacs version is >= 29 (instead of 30).
