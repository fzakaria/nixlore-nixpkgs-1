From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loupe: not reproducible
Date: Fri, 02 Feb 2024 21:52:59 +0000
Message-ID: <276442.c1924755484@nixpkgs.nixlore.dev>
In-Reply-To: <276442@nixpkgs.nixlore.dev>
References: <276442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276442#issuecomment-1924755484
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not sure: there indeed are some resource-related strings nearby (`help-overlay.ui` and `style-hc.css`), but the offending characters are between other strings that do not directly seem to be related to resources (`Loupe/`, `gnome/`, `actions/`) AFAICS?

It's interesting to note that this seems to be an ordering issue: both variations contain the same data, just in a different order.
